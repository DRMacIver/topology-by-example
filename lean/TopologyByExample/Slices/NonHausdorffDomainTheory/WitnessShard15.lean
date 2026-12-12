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
private noncomputable abbrev sp0 := ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp1 := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp2 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp3 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp4 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp5 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp6 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp7 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp8 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp9 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp10 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp11 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp12 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp13 := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp14 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp15 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp16 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp17 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp18 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp19 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))
private noncomputable abbrev sp20 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp21 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp22 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp24 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp25 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp26 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))
private noncomputable abbrev sp28 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp29 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp30 := (TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp31 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp32 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp33 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp34 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp35 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp36 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp37 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp38 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp39 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp40 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp41 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp42 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp43 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp44 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp45 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp46 := (TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)
private noncomputable abbrev sp47 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)
private noncomputable abbrev sp48 := (TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp49 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp50 := TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp51 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp52 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))
private noncomputable abbrev sp53 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp54 := (ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp55 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp56 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp57 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp58 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp59 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp60 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp61 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp62 := (ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp63 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)
private noncomputable abbrev sp64 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)
private noncomputable abbrev sp65 := (TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp66 := (TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp67 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp68 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)
private noncomputable abbrev sp69 := (CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))
private noncomputable abbrev sp70 := (TopologyByExample.TwoLimitSequence) × (ℚ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic75 _ _ _ Shared03.fact1204 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact1 : ¬(T1Space (sp36)) :=
  propLogic75 _ _ _ Shared02.fact871 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic75 _ _ _ Shared01.fact927 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact3 : ¬(T2Space (sp36)) :=
  propLogic75 _ _ _ Shared01.fact931 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic75 _ _ _ Shared03.fact362 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic75 _ _ _ Shared03.fact378 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic75 _ _ _ Shared03.fact379 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic75 _ _ _ Shared03.fact1184 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact8 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instScottTopologySpace
private theorem fact9 : TopologyByExample.ScottTopologySpace (sp61) :=
  propLogic46 _ _ _ Shared03.fact408 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact10 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic77 _ _ _ Shared03.fact371 fact9 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic75 _ _ _ Shared03.fact1187 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact12 : ¬(TopologyByExample.CSpace TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_cSpace
private theorem fact13 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic54 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact14 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic76 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact15 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instNoetherianSpace
private theorem fact16 : PrespectralSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic1 _ _ fact15 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact17 : LocallyCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact18 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact19 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic46 _ _ _ Shared03.fact397 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact20 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic77 _ _ _ Shared03.fact1198 fact19 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact21 : ¬(CompactSpace (sp36)) :=
  propLogic75 _ _ _ Shared03.fact1193 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact22 : LocallyCompactSpace (sp61) :=
  propLogic46 _ _ _ Shared03.fact396 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact23 : LocallyCompactSpace (sp36) :=
  propLogic77 _ _ _ Shared03.fact1197 fact22 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact24 : ¬(PrespectralSpace (sp36)) :=
  propLogic75 _ _ _ Shared03.fact1186 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact25 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  propLogic48 _ _ _ Shared03.fact392 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact26 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic76 _ _ _ fact25 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact27 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic75 _ _ _ Shared01.fact928 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact28 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic75 _ _ _ Shared01.fact932 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact29 : ¬(Finite (sp36)) :=
  propLogic75 _ _ _ Shared01.fact926 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact30 : ¬(Countable (sp36)) :=
  propLogic75 _ _ _ Shared03.fact1183 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact31 : ¬(FirstCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_firstCountableTopology
private theorem fact32 : ¬(FirstCountableTopology (sp61)) :=
  propLogic54 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact33 : ¬(FirstCountableTopology (sp36)) :=
  propLogic76 _ _ _ fact32 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact34 : ¬(SecondCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic13 _ _ fact31 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact35 : ¬(SecondCountableTopology (sp61)) :=
  propLogic54 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact36 : ¬(SecondCountableTopology (sp36)) :=
  propLogic76 _ _ _ fact35 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact37 : ¬(BaireSpace (sp36)) :=
  propLogic75 _ _ _ Shared03.fact1189 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact38 : T0Space TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instT0Space
private theorem fact39 : T0Space (sp61) :=
  propLogic46 _ _ _ Shared03.fact411 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact40 : T0Space (sp36) :=
  propLogic77 _ _ _ Shared03.fact377 fact39 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact41 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic27 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition42 : Nonempty TopologyByExample.RealScottSpace := by
  have h77 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition43 : Nonempty (sp36) := by
  have h78 : Nonempty TopologyByExample.RealScottSpace := condition42
  let : Nonempty TopologyByExample.RealScottSpace := h78
  have h76 : Nonempty (sp36) := inferInstance
  exact h76
private theorem fact44 : ¬(T1Space (sp19)) :=
  have _h79 : Nonempty (sp36) := condition43
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp36)))
private theorem fact45 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h82 : Nonempty (sp36) := condition43
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp36)))
private theorem fact46 : ¬(T2Space (sp19)) :=
  have _h85 : Nonempty (sp36) := condition43
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp36)))
private theorem fact47 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic27 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp36)))
private theorem fact48 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic27 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp36)))
private theorem fact49 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic27 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp36)))
private theorem fact50 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic27 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp36)))
private theorem fact51 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic28 _ _ fact10 («conditional_rule.open-extension-scott» (X := (sp36)))
private theorem fact52 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic27 _ _ fact11 («conditional_rule.open-extension-b-space» (X := (sp36)))
private theorem fact53 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic27 _ _ fact14 («conditional_rule.open-extension-c-space» (X := (sp36)))
private theorem fact54 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic28 _ _ fact20 («conditional_rule.open-extension-core-compact» (X := (sp36)))
private theorem fact55 : CompactSpace (sp19) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp36)))
private theorem fact56 : LocallyCompactSpace (sp19) :=
  propLogic28 _ _ fact23 («conditional_rule.open-extension-locally-compact» (X := (sp36)))
private theorem fact57 : ¬(PrespectralSpace (sp19)) :=
  propLogic27 _ _ fact24 («conditional_rule.open-extension-compact-open-basis» (X := (sp36)))
private theorem fact58 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic27 _ _ fact26 («conditional_rule.open-extension-coherent» (X := (sp36)))
private theorem fact59 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic27 _ _ fact27 («conditional_rule.open-extension-noetherian» (X := (sp36)))
private theorem fact60 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h114 : Nonempty (sp36) := condition43
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact61 : ¬(Finite (sp19)) :=
  propLogic27 _ _ fact29 («conditional_rule.open-extension-finite» (X := (sp36)))
private theorem fact62 : ¬(Countable (sp19)) :=
  propLogic27 _ _ fact30 («conditional_rule.open-extension-countable» (X := (sp36)))
private theorem fact63 : ¬(FirstCountableTopology (sp19)) :=
  propLogic27 _ _ fact33 («conditional_rule.open-extension-first-countable» (X := (sp36)))
private theorem fact64 : ¬(SecondCountableTopology (sp19)) :=
  propLogic27 _ _ fact36 («conditional_rule.open-extension-second-countable» (X := (sp36)))
private theorem fact65 : ¬(BaireSpace (sp19)) :=
  propLogic27 _ _ fact37 («conditional_rule.open-extension-baire» (X := (sp36)))
private theorem fact66 : T0Space (sp19) :=
  propLogic28 _ _ fact40 («conditional_rule.open-extension-t0» (X := (sp36)))
private theorem fact67 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_tdSpace
private theorem fact68 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic75 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact69 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic49 _ _ _ fact68 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact70 : ¬(T1Space (sp25)) :=
  propLogic52 _ _ _ Shared03.fact802 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact71 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic52 _ _ _ Shared03.fact787 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact72 : ¬(T2Space (sp25)) :=
  propLogic52 _ _ _ Shared03.fact804 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact73 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic52 _ _ _ Shared03.fact88 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact74 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic52 _ _ _ Shared03.fact796 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact75 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic52 _ _ _ Shared03.fact797 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact76 : ¬(AlexandrovDiscrete TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact77 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic75 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact78 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic49 _ _ _ fact77 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact79 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic77 _ _ _ fact8 Shared02.fact508 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact80 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic47 _ _ _ Shared03.fact1147 fact79 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact81 : ¬(TopologyByExample.BSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic2 _ _ fact12 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact82 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic75 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact83 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic49 _ _ _ fact82 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact84 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic75 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact85 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic49 _ _ _ fact84 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact86 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic77 _ _ _ fact18 Shared02.fact838 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact87 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic47 _ _ _ Shared03.fact73 fact86 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact88 : ¬(CompactSpace (sp48)) :=
  propLogic76 _ _ _ Shared02.fact836 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact89 : ¬(CompactSpace (sp25)) :=
  propLogic49 _ _ _ fact88 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact90 : LocallyCompactSpace (sp48) :=
  propLogic77 _ _ _ fact17 Shared02.fact843 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact91 : LocallyCompactSpace (sp25) :=
  propLogic47 _ _ _ Shared03.fact72 fact90 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact92 : PrespectralSpace (sp48) :=
  propLogic77 _ _ _ fact16 Shared02.fact837 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact93 : PrespectralSpace (sp25) :=
  propLogic47 _ _ _ Shared03.fact484 fact92 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact94 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic76 _ _ _ Shared02.fact483 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact95 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic49 _ _ _ fact94 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact96 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic76 _ _ _ Shared02.fact844 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact97 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic49 _ _ _ fact96 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact98 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic52 _ _ _ Shared03.fact808 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact99 : ¬(Finite (sp25)) :=
  propLogic52 _ _ _ Shared03.fact782 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact100 : ¬(Countable (sp48)) :=
  propLogic76 _ _ _ Shared02.fact839 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact101 : ¬(Countable (sp25)) :=
  propLogic49 _ _ _ fact100 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact102 : ¬(FirstCountableTopology (sp48)) :=
  propLogic75 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact103 : ¬(FirstCountableTopology (sp25)) :=
  propLogic49 _ _ _ fact102 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact104 : ¬(SecondCountableTopology (sp48)) :=
  propLogic76 _ _ _ Shared02.fact512 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact105 : ¬(SecondCountableTopology (sp25)) :=
  propLogic49 _ _ _ fact104 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact106 : ¬(BaireSpace (sp25)) :=
  propLogic52 _ _ _ Shared03.fact470 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact107 : T0Space (sp48) :=
  propLogic77 _ _ _ fact38 Shared02.fact524 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact108 : T0Space (sp25) :=
  propLogic47 _ _ _ Shared03.fact138 fact107 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact109 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic54 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact110 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic76 _ _ _ fact109 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact111 : ¬(T1Space (sp37)) :=
  propLogic75 _ _ _ Shared03.fact413 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact112 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic75 _ _ _ Shared03.fact403 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact113 : ¬(T2Space (sp37)) :=
  propLogic75 _ _ _ Shared03.fact414 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact114 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic48 _ _ _ Shared03.fact88 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact115 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic76 _ _ _ fact114 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact116 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic48 _ _ _ Shared03.fact796 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact117 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic76 _ _ _ fact116 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact118 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic48 _ _ _ Shared03.fact797 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact119 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic76 _ _ _ fact118 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact120 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic54 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact121 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic76 _ _ _ fact120 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact122 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic46 _ _ _ Shared03.fact1147 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact123 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic77 _ _ _ Shared03.fact408 fact122 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact124 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic54 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact125 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic76 _ _ _ fact124 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact126 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic54 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact127 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic76 _ _ _ fact126 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact128 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic46 _ _ _ Shared03.fact73 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact129 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic77 _ _ _ Shared03.fact397 fact128 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact130 : CompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic1 _ _ fact15 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact131 : CompactSpace (sp60) :=
  propLogic46 _ _ _ Shared03.fact481 fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact132 : CompactSpace (sp37) :=
  propLogic77 _ _ _ Shared03.fact393 fact131 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact133 : LocallyCompactSpace (sp60) :=
  propLogic46 _ _ _ Shared03.fact72 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact134 : LocallyCompactSpace (sp37) :=
  propLogic77 _ _ _ Shared03.fact396 fact133 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact135 : PrespectralSpace (sp60) :=
  propLogic46 _ _ _ Shared03.fact484 fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact136 : PrespectralSpace (sp37) :=
  propLogic77 _ _ _ Shared03.fact394 fact135 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact137 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic75 _ _ _ Shared03.fact392 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact138 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic75 _ _ _ Shared03.fact405 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact139 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic75 _ _ _ Shared03.fact416 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact140 : ¬(Finite (sp37)) :=
  propLogic75 _ _ _ Shared03.fact400 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact141 : ¬(Countable TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_countable
private theorem fact142 : ¬(Countable (sp60)) :=
  propLogic54 _ _ _ fact141 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact143 : ¬(Countable (sp37)) :=
  propLogic76 _ _ _ fact142 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact144 : ¬(FirstCountableTopology (sp60)) :=
  propLogic54 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact145 : ¬(FirstCountableTopology (sp37)) :=
  propLogic76 _ _ _ fact144 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact146 : ¬(SecondCountableTopology (sp60)) :=
  propLogic54 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact147 : ¬(SecondCountableTopology (sp37)) :=
  propLogic76 _ _ _ fact146 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact148 : ¬(BaireSpace (sp60)) :=
  propLogic48 _ _ _ Shared03.fact470 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact149 : ¬(BaireSpace (sp37)) :=
  propLogic76 _ _ _ fact148 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact150 : T0Space (sp60) :=
  propLogic46 _ _ _ Shared03.fact138 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact151 : T0Space (sp37) :=
  propLogic77 _ _ _ Shared03.fact411 fact150 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp60)))
private theorem fact152 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic48 _ _ _ Shared03.fact1204 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact153 : ¬(T1Space (sp59)) :=
  propLogic48 _ _ _ Shared02.fact871 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact154 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic48 _ _ _ Shared01.fact927 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact155 : ¬(T2Space (sp59)) :=
  propLogic48 _ _ _ Shared01.fact931 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact156 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic48 _ _ _ Shared03.fact362 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact157 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic48 _ _ _ Shared03.fact378 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact158 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic48 _ _ _ Shared03.fact379 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact159 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic48 _ _ _ Shared03.fact1184 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact160 : TopologyByExample.ScottTopologySpace (sp59) :=
  propLogic46 _ _ _ Shared03.fact371 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact161 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic48 _ _ _ Shared03.fact1187 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact162 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic54 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact163 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic46 _ _ _ Shared03.fact1198 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact164 : ¬(CompactSpace (sp59)) :=
  propLogic48 _ _ _ Shared03.fact1193 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact165 : LocallyCompactSpace (sp59) :=
  propLogic46 _ _ _ Shared03.fact1197 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact166 : ¬(PrespectralSpace (sp59)) :=
  propLogic48 _ _ _ Shared03.fact1186 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact167 : TopologyByExample.CoherentSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic1 _ _ fact15 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact168 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic46 _ _ _ Shared03.fact356 fact167 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact169 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic48 _ _ _ Shared01.fact928 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact170 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic48 _ _ _ Shared01.fact932 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact171 : ¬(Finite (sp59)) :=
  propLogic48 _ _ _ Shared01.fact926 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact172 : ¬(Countable (sp59)) :=
  propLogic48 _ _ _ Shared03.fact1183 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact173 : ¬(FirstCountableTopology (sp59)) :=
  propLogic54 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact174 : ¬(SecondCountableTopology (sp59)) :=
  propLogic54 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact175 : ¬(BaireSpace (sp59)) :=
  propLogic48 _ _ _ Shared03.fact1189 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact176 : T0Space (sp59) :=
  propLogic46 _ _ _ Shared03.fact377 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact177 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic27 _ _ fact152 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition178 : Nonempty (sp59) := by
  have h348 : Nonempty TopologyByExample.RealScottSpace := condition42
  let : Nonempty TopologyByExample.RealScottSpace := h348
  have h347 : Nonempty (sp59) := inferInstance
  exact h347
private theorem fact179 : ¬(T1Space (sp42)) :=
  have _h349 : Nonempty (sp59) := condition178
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact180 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h352 : Nonempty (sp59) := condition178
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact181 : ¬(T2Space (sp42)) :=
  have _h355 : Nonempty (sp59) := condition178
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact182 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic27 _ _ fact156 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact183 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic27 _ _ fact157 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact184 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic27 _ _ fact158 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact185 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic27 _ _ fact159 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact186 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic28 _ _ fact160 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact187 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic27 _ _ fact161 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact188 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic27 _ _ fact162 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact189 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic28 _ _ fact163 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact190 : CompactSpace (sp42) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact191 : LocallyCompactSpace (sp42) :=
  propLogic28 _ _ fact165 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact192 : ¬(PrespectralSpace (sp42)) :=
  propLogic27 _ _ fact166 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact193 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic28 _ _ fact168 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact194 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic27 _ _ fact169 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact195 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h384 : Nonempty (sp59) := condition178
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact196 : ¬(Finite (sp42)) :=
  propLogic27 _ _ fact171 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact197 : ¬(Countable (sp42)) :=
  propLogic27 _ _ fact172 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact198 : ¬(FirstCountableTopology (sp42)) :=
  propLogic27 _ _ fact173 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact199 : ¬(SecondCountableTopology (sp42)) :=
  propLogic27 _ _ fact174 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact200 : ¬(BaireSpace (sp42)) :=
  propLogic27 _ _ fact175 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact201 : T0Space (sp42) :=
  propLogic28 _ _ fact176 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact202 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic76 _ _ _ fact109 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact203 : ¬(T1Space (sp60)) :=
  propLogic48 _ _ _ Shared03.fact802 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact204 : ¬(T1Space (sp49)) :=
  propLogic76 _ _ _ fact203 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact205 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic48 _ _ _ Shared03.fact787 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact206 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic76 _ _ _ fact205 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact207 : ¬(T2Space (sp60)) :=
  propLogic48 _ _ _ Shared03.fact804 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact208 : ¬(T2Space (sp49)) :=
  propLogic76 _ _ _ fact207 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact209 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic76 _ _ _ fact114 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact210 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic76 _ _ _ fact116 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact211 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic76 _ _ _ fact118 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact212 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic76 _ _ _ fact120 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact213 : TopologyByExample.ScottTopologySpace (sp49) :=
  propLogic77 _ _ _ Shared02.fact229 fact122 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact214 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic76 _ _ _ fact124 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact215 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic76 _ _ _ fact126 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact216 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic77 _ _ _ Shared02.fact222 fact128 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact217 : ¬(CompactSpace (sp49)) :=
  propLogic75 _ _ _ Shared02.fact217 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact218 : LocallyCompactSpace (sp49) :=
  propLogic77 _ _ _ Shared02.fact221 fact133 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact219 : PrespectralSpace (sp49) :=
  propLogic77 _ _ _ Shared02.fact218 fact135 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact220 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic46 _ _ _ Shared02.fact376 fact167 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact221 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic77 _ _ _ Shared02.fact215 fact220 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact222 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic75 _ _ _ Shared02.fact227 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact223 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic48 _ _ _ Shared03.fact808 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact224 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic76 _ _ _ fact223 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact225 : ¬(Finite (sp49)) :=
  propLogic75 _ _ _ Shared02.fact216 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact226 : ¬(Countable (sp49)) :=
  propLogic75 _ _ _ Shared02.fact223 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact227 : ¬(FirstCountableTopology (sp49)) :=
  propLogic76 _ _ _ fact144 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact228 : ¬(SecondCountableTopology (sp49)) :=
  propLogic75 _ _ _ Shared02.fact230 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact229 : ¬(BaireSpace (sp49)) :=
  propLogic76 _ _ _ fact148 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact230 : T0Space (sp49) :=
  propLogic77 _ _ _ Shared02.fact232 fact150 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact231 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic76 _ _ _ fact109 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact232 : ¬(T1Space (sp22)) :=
  propLogic75 _ _ _ Shared02.fact287 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact233 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic75 _ _ _ Shared02.fact271 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact234 : ¬(T2Space (sp22)) :=
  propLogic75 _ _ _ Shared02.fact289 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact235 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic76 _ _ _ fact114 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact236 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic76 _ _ _ fact116 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact237 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic76 _ _ _ fact118 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact238 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic76 _ _ _ fact120 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact239 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic77 _ _ _ Shared02.fact276 fact122 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact240 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic76 _ _ _ fact124 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact241 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic76 _ _ _ fact126 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact242 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic77 _ _ _ Shared02.fact259 fact128 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact243 : CompactSpace (sp22) :=
  propLogic77 _ _ _ Shared02.fact250 fact131 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact244 : LocallyCompactSpace (sp22) :=
  propLogic77 _ _ _ Shared02.fact272 fact133 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact245 : PrespectralSpace (sp22) :=
  propLogic77 _ _ _ Shared02.fact254 fact135 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact246 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic77 _ _ _ Shared02.fact248 fact220 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact247 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic75 _ _ _ Shared02.fact263 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact248 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic75 _ _ _ Shared02.fact300 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact249 : ¬(Finite (sp22)) :=
  propLogic75 _ _ _ Shared02.fact264 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact250 : ¬(Countable (sp22)) :=
  propLogic75 _ _ _ Shared02.fact261 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact251 : ¬(FirstCountableTopology (sp22)) :=
  propLogic76 _ _ _ fact144 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact252 : ¬(SecondCountableTopology (sp22)) :=
  propLogic75 _ _ _ Shared02.fact278 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact253 : ¬(BaireSpace (sp22)) :=
  propLogic76 _ _ _ fact148 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact254 : T0Space (sp22) :=
  propLogic77 _ _ _ Shared02.fact286 fact150 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp60)))
private theorem fact255 : TopologicalSpace.NoetherianSpace (sp60) :=
  propLogic46 _ _ _ Shared03.fact477 fact15 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact256 : ¬(Finite (sp60)) :=
  propLogic48 _ _ _ Shared03.fact782 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact257 : TopologyByExample.TDSpace (sp54) :=
  propLogic77 _ _ _ Shared03.fact881 Shared00.fact915 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact258 : T1Space (sp54) :=
  propLogic77 _ _ _ Shared03.fact876 Shared00.fact918 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact259 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic76 _ _ _ Shared00.fact907 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact260 : ¬(T2Space (sp54)) :=
  propLogic76 _ _ _ Shared00.fact919 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact261 : TopologyByExample.DSpace (sp54) :=
  propLogic77 _ _ _ Shared03.fact877 Shared00.fact904 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact262 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic76 _ _ _ Shared00.fact920 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact263 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic76 _ _ _ Shared00.fact913 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact264 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic76 _ _ _ Shared00.fact884 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact265 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic76 _ _ _ Shared00.fact911 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact266 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic76 _ _ _ Shared00.fact885 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact267 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic76 _ _ _ Shared00.fact887 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact268 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic75 _ _ _ Shared03.fact875 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact269 : ¬(CompactSpace (sp54)) :=
  propLogic75 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact270 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic75 _ _ _ Shared03.fact853 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact271 : ¬(PrespectralSpace (sp54)) :=
  propLogic75 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact272 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic76 _ _ _ Shared00.fact889 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact273 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic76 _ _ _ Shared00.fact910 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact274 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic76 _ _ _ Shared00.fact921 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact275 : ¬(Finite (sp54)) :=
  propLogic76 _ _ _ Shared00.fact905 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact276 : Countable (sp54) :=
  propLogic77 _ _ _ Shared03.fact859 Shared00.fact900 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact277 : ¬(FirstCountableTopology (sp54)) :=
  propLogic76 _ _ _ Shared00.fact906 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact278 : ¬(SecondCountableTopology (sp54)) :=
  propLogic76 _ _ _ Shared00.fact912 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact279 : ¬(BaireSpace (sp54)) :=
  propLogic76 _ _ _ Shared00.fact886 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact280 : T0Space (sp54) :=
  propLogic77 _ _ _ Shared03.fact884 Shared00.fact917 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact281 : TopologyByExample.TDSpace (sp62) :=
  propLogic77 _ _ _ Shared03.fact881 Shared03.fact844 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp66)))
private theorem fact282 : ¬(T1Space (sp62)) :=
  propLogic76 _ _ _ Shared03.fact847 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp66)))
private theorem fact283 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic76 _ _ _ Shared03.fact838 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact284 : ¬(T2Space (sp62)) :=
  propLogic76 _ _ _ Shared03.fact848 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp66)))
private theorem fact285 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic76 _ _ _ Shared03.fact835 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact286 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic76 _ _ _ Shared03.fact849 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp66)))
private theorem fact287 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic76 _ _ _ Shared03.fact843 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp66)))
private theorem fact288 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic76 _ _ _ Shared03.fact815 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp66)))
private theorem fact289 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic76 _ _ _ Shared03.fact841 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp66)))
private theorem fact290 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic76 _ _ _ Shared03.fact819 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact291 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic76 _ _ _ Shared03.fact821 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact292 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic75 _ _ _ Shared03.fact875 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp66)))
private theorem fact293 : ¬(CompactSpace (sp62)) :=
  propLogic75 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp66)))
private theorem fact294 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic75 _ _ _ Shared03.fact853 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp66)))
private theorem fact295 : ¬(PrespectralSpace (sp62)) :=
  propLogic75 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp66)))
private theorem fact296 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  propLogic76 _ _ _ Shared03.fact823 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition297 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h590 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h590
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition298 : Nonempty TopologyByExample.NatUpperSpace := by
  have h592 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h592
private theorem fact299 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  have _h591 : Nonempty TopologyByExample.TwoLimitSequence := condition297
  have _h593 : Nonempty TopologyByExample.NatUpperSpace := condition298
  propLogic52 _ _ _ Shared01.fact1265 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact300 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic76 _ _ _ fact299 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp66)))
private theorem fact301 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic76 _ _ _ Shared03.fact850 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp66)))
private theorem fact302 : ¬(Finite (sp66)) :=
  have _h600 : Nonempty TopologyByExample.TwoLimitSequence := condition297
  have _h601 : Nonempty TopologyByExample.NatUpperSpace := condition298
  propLogic49 _ _ _ Shared03.fact782 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact303 : ¬(Finite (sp62)) :=
  propLogic76 _ _ _ fact302 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp66)))
private theorem fact304 : Countable (sp62) :=
  propLogic77 _ _ _ Shared03.fact859 Shared03.fact834 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp66)))
private theorem fact305 : FirstCountableTopology (sp62) :=
  propLogic77 _ _ _ Shared03.fact879 Shared03.fact837 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp66)))
private theorem fact306 : SecondCountableTopology (sp62) :=
  propLogic77 _ _ _ Shared03.fact883 Shared03.fact842 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp66)))
private theorem fact307 : ¬(BaireSpace (sp62)) :=
  propLogic76 _ _ _ Shared03.fact820 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp66)))
private theorem fact308 : T0Space (sp62) :=
  propLogic77 _ _ _ Shared03.fact884 Shared03.fact846 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp66)))
private theorem fact309 : TopologyByExample.TDSpace (sp69) :=
  propLogic47 _ _ _ Shared03.fact344 Shared00.fact962 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact310 : T1Space (sp69) :=
  propLogic47 _ _ _ Shared03.fact311 Shared00.fact964 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact311 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic52 _ _ _ Shared03.fact543 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact312 : ¬(T2Space (sp69)) :=
  propLogic52 _ _ _ Shared03.fact553 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact313 : TopologyByExample.DSpace (sp69) :=
  propLogic47 _ _ _ Shared03.fact312 Shared00.fact957 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact314 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic52 _ _ _ Shared03.fact313 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact315 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic52 _ _ _ Shared03.fact314 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact316 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic52 _ _ _ Shared03.fact309 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact317 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic52 _ _ _ Shared03.fact345 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact318 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic52 _ _ _ Shared03.fact316 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact319 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic52 _ _ _ Shared03.fact315 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition320 : Nonempty ℚ := by
  have h639 : Nonempty ℚ := inferInstance
  exact h639
private theorem fact321 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  have _h638 : Nonempty TopologyByExample.TwoLimitSequence := condition297
  have _h640 : Nonempty ℚ := condition320
  propLogic54 _ _ _ Shared03.fact875 («conditional_rule.product-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact322 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic49 _ _ _ fact321 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact323 : ¬(CompactSpace (sp70)) :=
  have _h645 : Nonempty TopologyByExample.TwoLimitSequence := condition297
  have _h646 : Nonempty ℚ := condition320
  propLogic54 _ _ _ Shared03.fact866 («conditional_rule.product-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact324 : ¬(CompactSpace (sp69)) :=
  propLogic49 _ _ _ fact323 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact325 : ¬(LocallyCompactSpace (sp70)) :=
  have _h651 : Nonempty TopologyByExample.TwoLimitSequence := condition297
  have _h652 : Nonempty ℚ := condition320
  propLogic66 _ _ _ Shared03.fact853 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact326 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic49 _ _ _ fact325 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact327 : ¬(PrespectralSpace (sp70)) :=
  have _h657 : Nonempty TopologyByExample.TwoLimitSequence := condition297
  have _h658 : Nonempty ℚ := condition320
  propLogic54 _ _ _ Shared03.fact867 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact328 : ¬(PrespectralSpace (sp69)) :=
  propLogic49 _ _ _ fact327 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact329 : ¬(TopologyByExample.CoherentSpace (sp69)) :=
  propLogic49 _ _ _ Shared00.fact955 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact330 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  have _h665 : Nonempty TopologyByExample.TwoLimitSequence := condition297
  have _h666 : Nonempty ℚ := condition320
  propLogic54 _ _ _ Shared03.fact880 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact331 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic49 _ _ _ fact330 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact332 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic52 _ _ _ Shared03.fact557 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact333 : ¬(Finite (sp69)) :=
  propLogic52 _ _ _ Shared03.fact337 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact334 : Countable (sp69) :=
  propLogic47 _ _ _ Shared03.fact318 Shared00.fact956 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact335 : FirstCountableTopology (sp70) :=
  propLogic6 _ _ _ Shared03.fact836 Shared03.fact879 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact336 : FirstCountableTopology (sp69) :=
  propLogic47 _ _ _ Shared03.fact340 fact335 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact337 : SecondCountableTopology (sp70) :=
  propLogic6 _ _ _ Shared03.fact831 Shared03.fact883 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact338 : SecondCountableTopology (sp69) :=
  propLogic47 _ _ _ Shared03.fact339 fact337 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact339 : ¬(BaireSpace (sp69)) :=
  propLogic52 _ _ _ Shared03.fact322 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact340 : T0Space (sp69) :=
  propLogic47 _ _ _ Shared03.fact350 Shared00.fact963 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact341 : ¬(AlexandrovDiscrete (sp70)) :=
  have _h688 : Nonempty TopologyByExample.TwoLimitSequence := condition297
  have _h689 : Nonempty ℚ := condition320
  propLogic54 _ _ _ Shared03.fact854 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact342 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  have _h692 : Nonempty TopologyByExample.TwoLimitSequence := condition297
  have _h693 : Nonempty ℚ := condition320
  propLogic60 _ _ _ _ _ Shared03.fact882 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact343 : ¬(TopologyByExample.BSpace (sp70)) :=
  have _h696 : Nonempty TopologyByExample.TwoLimitSequence := condition297
  have _h697 : Nonempty ℚ := condition320
  propLogic54 _ _ _ Shared03.fact856 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact344 : ¬(TopologyByExample.CSpace (sp70)) :=
  have _h700 : Nonempty TopologyByExample.TwoLimitSequence := condition297
  have _h701 : Nonempty ℚ := condition320
  propLogic54 _ _ _ Shared03.fact855 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact345 : ¬(Finite (sp70)) :=
  have _h704 : Nonempty TopologyByExample.TwoLimitSequence := condition297
  have _h705 : Nonempty ℚ := condition320
  propLogic54 _ _ _ Shared03.fact878 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact346 : ¬(T1Space (sp20)) :=
  propLogic75 _ _ _ Shared03.fact551 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (sp66))))
private theorem fact347 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic75 _ _ _ Shared02.fact906 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (sp66))))
private theorem fact348 : ¬(T2Space (sp20)) :=
  propLogic75 _ _ _ Shared02.fact921 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (sp66))))
private theorem fact349 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic75 _ _ _ Shared02.fact925 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (sp66))))
private theorem fact350 : ¬(BaireSpace (sp20)) :=
  propLogic76 _ _ _ Shared02.fact1103 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (sp66))))
private theorem fact351 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic52 _ _ _ Shared03.fact26 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact352 : ¬(T1Space (sp43)) :=
  propLogic52 _ _ _ Shared03.fact551 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact353 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic52 _ _ _ Shared02.fact906 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact354 : ¬(T2Space (sp43)) :=
  propLogic52 _ _ _ Shared02.fact921 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact355 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic49 _ _ _ Shared03.fact835 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact356 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic49 _ _ _ Shared03.fact849 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact357 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic49 _ _ _ Shared03.fact843 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact358 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic52 _ _ _ Shared03.fact27 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact359 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic49 _ _ _ Shared03.fact841 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact360 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic49 _ _ _ Shared03.fact819 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact361 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic49 _ _ _ Shared03.fact821 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact362 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic47 _ _ _ Shared03.fact60 Shared03.fact830 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact363 : CompactSpace (sp43) :=
  propLogic47 _ _ _ Shared03.fact454 Shared03.fact825 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact364 : LocallyCompactSpace (sp43) :=
  propLogic47 _ _ _ Shared03.fact59 Shared03.fact839 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact365 : PrespectralSpace (sp43) :=
  propLogic47 _ _ _ Shared03.fact456 Shared03.fact827 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact366 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic49 _ _ _ Shared03.fact823 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact367 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic49 _ _ _ fact299 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact368 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic52 _ _ _ Shared02.fact925 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact369 : ¬(Finite (sp43)) :=
  propLogic52 _ _ _ Shared03.fact93 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact370 : Countable (sp43) :=
  propLogic47 _ _ _ Shared03.fact78 Shared03.fact834 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact371 : FirstCountableTopology (sp43) :=
  propLogic47 _ _ _ Shared03.fact541 Shared03.fact837 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact372 : SecondCountableTopology (sp43) :=
  propLogic47 _ _ _ Shared03.fact540 Shared03.fact842 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact373 : ¬(BaireSpace (sp43)) :=
  propLogic49 _ _ _ Shared03.fact820 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact374 : T0Space (sp43) :=
  propLogic47 _ _ _ Shared03.fact25 Shared03.fact846 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact375 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic76 _ _ _ Shared03.fact1132 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact376 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic49 _ _ _ fact375 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact377 : ¬(T1Space (sp3)) :=
  propLogic52 _ _ _ Shared01.fact970 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact378 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic52 _ _ _ Shared01.fact950 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact379 : ¬(T2Space (sp3)) :=
  propLogic52 _ _ _ Shared01.fact971 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact380 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic52 _ _ _ Shared01.fact948 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact381 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic52 _ _ _ Shared01.fact972 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact382 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic52 _ _ _ Shared01.fact967 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact383 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic76 _ _ _ Shared03.fact1081 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact384 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic49 _ _ _ fact383 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact385 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic77 _ _ _ fact8 Shared03.fact1123 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact386 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic47 _ _ _ Shared01.fact963 fact385 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact387 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic76 _ _ _ Shared03.fact1085 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact388 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic49 _ _ _ fact387 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact389 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic75 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact390 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic49 _ _ _ fact389 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact391 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic77 _ _ _ fact18 Shared03.fact1103 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact392 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic47 _ _ _ Shared01.fact945 fact391 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact393 : ¬(CompactSpace (sp3)) :=
  propLogic52 _ _ _ Shared01.fact939 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact394 : LocallyCompactSpace (sp30) :=
  propLogic77 _ _ _ fact17 Shared03.fact1116 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact395 : LocallyCompactSpace (sp3) :=
  propLogic47 _ _ _ Shared01.fact951 fact394 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact396 : ¬(PrespectralSpace (sp30)) :=
  propLogic76 _ _ _ Shared03.fact1097 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact397 : ¬(PrespectralSpace (sp3)) :=
  propLogic49 _ _ _ fact396 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact398 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic76 _ _ _ Shared03.fact1090 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact399 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic49 _ _ _ fact398 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact400 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic52 _ _ _ Shared01.fact953 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact401 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic52 _ _ _ Shared01.fact973 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact402 : ¬(Finite (sp3)) :=
  propLogic52 _ _ _ Shared01.fact949 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact403 : ¬(Countable (sp3)) :=
  propLogic52 _ _ _ Shared01.fact947 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact404 : ¬(FirstCountableTopology (sp30)) :=
  propLogic75 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact405 : ¬(FirstCountableTopology (sp3)) :=
  propLogic49 _ _ _ fact404 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact406 : ¬(SecondCountableTopology (sp3)) :=
  propLogic52 _ _ _ Shared01.fact966 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact407 : BaireSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instBaireSpace
private theorem fact408 : BaireSpace (sp30) :=
  propLogic77 _ _ _ fact407 Shared03.fact1088 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact409 : BaireSpace (sp3) :=
  propLogic47 _ _ _ Shared01.fact936 fact408 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact410 : T0Space (sp30) :=
  propLogic77 _ _ _ fact38 Shared03.fact1134 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact411 : T0Space (sp3) :=
  propLogic47 _ _ _ Shared01.fact969 fact410 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp30)))
private theorem fact412 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic76 _ _ _ fact375 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition413 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h842 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h842
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition414 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h844 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h844
private theorem fact415 : ¬(T1Space (sp64)) :=
  have _h843 : Nonempty TopologyByExample.PosetTwoZeros := condition413
  have _h845 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition414
  propLogic48 _ _ _ Shared03.fact413 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact416 : ¬(T1Space (sp30)) :=
  propLogic76 _ _ _ fact415 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact417 : ¬(T1Space (sp16)) :=
  propLogic76 _ _ _ fact416 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact418 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h852 : Nonempty TopologyByExample.PosetTwoZeros := condition413
  have _h853 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition414
  propLogic55 _ _ _ Shared03.fact403 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact419 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic76 _ _ _ fact418 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact420 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic76 _ _ _ fact419 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact421 : ¬(T2Space (sp64)) :=
  have _h860 : Nonempty TopologyByExample.PosetTwoZeros := condition413
  have _h861 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition414
  propLogic48 _ _ _ Shared03.fact414 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact422 : ¬(T2Space (sp30)) :=
  propLogic76 _ _ _ fact421 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact423 : ¬(T2Space (sp16)) :=
  propLogic76 _ _ _ fact422 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact424 : TopologyByExample.DSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instDSpace
private theorem fact425 : TopologyByExample.DSpace (sp30) :=
  propLogic77 _ _ _ fact424 Shared03.fact1122 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact426 : TopologyByExample.DSpace (sp16) :=
  propLogic77 _ _ _ Shared02.fact225 fact425 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact427 : TopologyByExample.SoberSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instSoberSpace
private theorem fact428 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic0 _ _ fact427 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact429 : TopologyByExample.SoberSpace (sp64) :=
  propLogic6 _ _ _ Shared03.fact410 Shared03.fact937 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact430 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic0 _ _ fact429 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp64)))
private theorem fact431 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic77 _ _ _ fact428 fact430 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact432 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic77 _ _ _ Shared02.fact234 fact431 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact433 : TopologyByExample.SoberSpace (sp30) :=
  propLogic77 _ _ _ fact427 fact429 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact434 : TopologyByExample.SoberSpace (sp16) :=
  propLogic77 _ _ _ Shared02.fact231 fact433 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact435 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic76 _ _ _ fact383 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact436 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic77 _ _ _ Shared02.fact229 fact385 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact437 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic76 _ _ _ fact387 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact438 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic76 _ _ _ fact389 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact439 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic77 _ _ _ Shared02.fact222 fact391 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact440 : ¬(CompactSpace (sp16)) :=
  propLogic75 _ _ _ Shared02.fact217 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact441 : LocallyCompactSpace (sp16) :=
  propLogic77 _ _ _ Shared02.fact221 fact394 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact442 : ¬(PrespectralSpace (sp16)) :=
  propLogic76 _ _ _ fact396 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact443 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic76 _ _ _ fact398 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact444 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic75 _ _ _ Shared02.fact227 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact445 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h906 : Nonempty TopologyByExample.PosetTwoZeros := condition413
  have _h907 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition414
  propLogic48 _ _ _ Shared03.fact416 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact446 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic76 _ _ _ fact445 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact447 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic76 _ _ _ fact446 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact448 : ¬(Finite (sp16)) :=
  propLogic75 _ _ _ Shared02.fact216 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact449 : ¬(Countable (sp16)) :=
  propLogic75 _ _ _ Shared02.fact223 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact450 : ¬(FirstCountableTopology (sp16)) :=
  propLogic76 _ _ _ fact404 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact451 : ¬(SecondCountableTopology (sp16)) :=
  propLogic75 _ _ _ Shared02.fact230 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact452 : BaireSpace (sp16) :=
  propLogic77 _ _ _ Shared02.fact210 fact408 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact453 : T0Space (sp16) :=
  propLogic77 _ _ _ Shared02.fact232 fact410 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact454 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic49 _ _ _ fact375 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact455 : ¬(T1Space (sp6)) :=
  propLogic52 _ _ _ Shared03.fact753 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact456 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic52 _ _ _ Shared02.fact1180 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact457 : ¬(T2Space (sp6)) :=
  propLogic52 _ _ _ Shared02.fact1202 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact458 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic52 _ _ _ Shared03.fact737 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact459 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic52 _ _ _ Shared03.fact747 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact460 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic52 _ _ _ Shared03.fact748 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact461 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic49 _ _ _ fact383 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact462 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic47 _ _ _ Shared03.fact1217 fact385 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact463 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic49 _ _ _ fact387 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact464 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic49 _ _ _ fact389 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact465 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic47 _ _ _ Shared02.fact1167 fact391 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact466 : CompactSpace (sp30) :=
  propLogic77 _ _ _ fact130 Shared03.fact1095 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact467 : CompactSpace (sp6) :=
  propLogic47 _ _ _ Shared02.fact1251 fact466 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact468 : LocallyCompactSpace (sp6) :=
  propLogic47 _ _ _ Shared02.fact1166 fact394 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact469 : ¬(PrespectralSpace (sp6)) :=
  propLogic49 _ _ _ fact396 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact470 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic49 _ _ _ fact398 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact471 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic76 _ _ _ Shared03.fact1118 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact472 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic49 _ _ _ fact471 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact473 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic52 _ _ _ Shared02.fact1206 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact474 : ¬(Finite (sp6)) :=
  propLogic52 _ _ _ Shared02.fact1175 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact475 : ¬(Countable (sp64)) :=
  have _h968 : Nonempty TopologyByExample.PosetTwoZeros := condition413
  have _h969 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition414
  propLogic54 _ _ _ Shared03.fact1077 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact476 : ¬(Countable (sp30)) :=
  propLogic76 _ _ _ fact475 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact477 : ¬(Countable (sp6)) :=
  propLogic49 _ _ _ fact476 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact478 : ¬(FirstCountableTopology (sp6)) :=
  propLogic49 _ _ _ fact404 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact479 : ¬(SecondCountableTopology (sp30)) :=
  propLogic75 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact480 : ¬(SecondCountableTopology (sp6)) :=
  propLogic49 _ _ _ fact479 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact481 : BaireSpace (sp6) :=
  propLogic47 _ _ _ Shared03.fact732 fact408 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact482 : T0Space (sp6) :=
  propLogic47 _ _ _ Shared03.fact746 fact410 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp30)))
private theorem fact483 : ¬(Finite (sp64)) :=
  have _h985 : Nonempty TopologyByExample.PosetTwoZeros := condition413
  have _h986 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition414
  propLogic48 _ _ _ Shared03.fact400 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact484 : ¬(Finite (sp30)) :=
  propLogic76 _ _ _ fact483 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp64)))
private theorem fact485 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic49 _ _ _ fact68 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact486 : ¬(T1Space (sp18)) :=
  propLogic52 _ _ _ Shared03.fact753 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact487 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic52 _ _ _ Shared02.fact1180 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact488 : ¬(T2Space (sp18)) :=
  propLogic52 _ _ _ Shared02.fact1202 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact489 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic52 _ _ _ Shared03.fact737 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact490 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic52 _ _ _ Shared03.fact747 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact491 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic52 _ _ _ Shared03.fact748 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact492 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic49 _ _ _ fact77 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact493 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic47 _ _ _ Shared03.fact1217 fact79 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact494 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic49 _ _ _ fact82 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact495 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic49 _ _ _ fact84 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact496 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic47 _ _ _ Shared02.fact1167 fact86 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact497 : ¬(CompactSpace (sp18)) :=
  propLogic49 _ _ _ fact88 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact498 : LocallyCompactSpace (sp18) :=
  propLogic47 _ _ _ Shared02.fact1166 fact90 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact499 : PrespectralSpace (sp18) :=
  propLogic47 _ _ _ Shared02.fact1162 fact92 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact500 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic49 _ _ _ fact94 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact501 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic49 _ _ _ fact96 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact502 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic52 _ _ _ Shared02.fact1206 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact503 : ¬(Finite (sp18)) :=
  propLogic52 _ _ _ Shared02.fact1175 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact504 : ¬(Countable (sp18)) :=
  propLogic49 _ _ _ fact100 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact505 : ¬(FirstCountableTopology (sp18)) :=
  propLogic49 _ _ _ fact102 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact506 : ¬(SecondCountableTopology (sp18)) :=
  propLogic49 _ _ _ fact104 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact507 : BaireSpace (sp48) :=
  propLogic77 _ _ _ fact407 Shared02.fact835 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact508 : BaireSpace (sp18) :=
  propLogic47 _ _ _ Shared03.fact732 fact507 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact509 : T0Space (sp18) :=
  propLogic47 _ _ _ Shared03.fact746 fact107 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact510 : ¬(T1Space (sp48)) :=
  propLogic76 _ _ _ Shared02.fact847 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact511 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic76 _ _ _ Shared02.fact842 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact512 : ¬(T2Space (sp48)) :=
  propLogic76 _ _ _ Shared02.fact849 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact513 : TopologyByExample.DSpace (sp48) :=
  propLogic77 _ _ _ fact424 Shared02.fact507 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact514 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic77 _ _ _ fact428 Shared02.fact850 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact515 : TopologyByExample.SoberSpace (sp48) :=
  propLogic77 _ _ _ fact427 Shared02.fact846 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact516 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic76 _ _ _ Shared02.fact854 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact517 : ¬(Finite (sp48)) :=
  propLogic76 _ _ _ Shared02.fact840 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact518 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic54 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact519 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic76 _ _ _ fact518 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact520 : ¬(T1Space (sp33)) :=
  propLogic75 _ _ _ Shared03.fact413 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact521 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic75 _ _ _ Shared03.fact403 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact522 : ¬(T2Space (sp33)) :=
  propLogic75 _ _ _ Shared03.fact414 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact523 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic48 _ _ _ Shared03.fact737 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact524 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic76 _ _ _ fact523 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact525 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic48 _ _ _ Shared03.fact747 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact526 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic76 _ _ _ fact525 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact527 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic48 _ _ _ Shared03.fact748 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact528 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic76 _ _ _ fact527 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact529 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic54 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact530 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic76 _ _ _ fact529 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact531 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic46 _ _ _ Shared03.fact1217 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact532 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic77 _ _ _ Shared03.fact408 fact531 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact533 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic54 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact534 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic76 _ _ _ fact533 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact535 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic54 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact536 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic76 _ _ _ fact535 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact537 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic46 _ _ _ Shared02.fact1167 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact538 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic77 _ _ _ Shared03.fact397 fact537 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact539 : CompactSpace (sp57) :=
  propLogic46 _ _ _ Shared02.fact1251 fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact540 : CompactSpace (sp33) :=
  propLogic77 _ _ _ Shared03.fact393 fact539 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact541 : LocallyCompactSpace (sp57) :=
  propLogic46 _ _ _ Shared02.fact1166 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact542 : LocallyCompactSpace (sp33) :=
  propLogic77 _ _ _ Shared03.fact396 fact541 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact543 : PrespectralSpace (sp57) :=
  propLogic46 _ _ _ Shared02.fact1162 fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact544 : PrespectralSpace (sp33) :=
  propLogic77 _ _ _ Shared03.fact394 fact543 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact545 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic75 _ _ _ Shared03.fact392 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact546 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic75 _ _ _ Shared03.fact405 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact547 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic75 _ _ _ Shared03.fact416 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact548 : ¬(Finite (sp33)) :=
  propLogic75 _ _ _ Shared03.fact400 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact549 : ¬(Countable (sp57)) :=
  propLogic54 _ _ _ fact141 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact550 : ¬(Countable (sp33)) :=
  propLogic76 _ _ _ fact549 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact551 : ¬(FirstCountableTopology (sp57)) :=
  propLogic54 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact552 : ¬(FirstCountableTopology (sp33)) :=
  propLogic76 _ _ _ fact551 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact553 : ¬(SecondCountableTopology (sp57)) :=
  propLogic54 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact554 : ¬(SecondCountableTopology (sp33)) :=
  propLogic76 _ _ _ fact553 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact555 : BaireSpace (sp57) :=
  propLogic46 _ _ _ Shared03.fact732 fact407 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact556 : BaireSpace (sp33) :=
  propLogic77 _ _ _ Shared03.fact390 fact555 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact557 : T0Space (sp57) :=
  propLogic46 _ _ _ Shared03.fact746 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact558 : T0Space (sp33) :=
  propLogic77 _ _ _ Shared03.fact411 fact557 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp57)))
private theorem fact559 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic54 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact560 : ¬(T1Space (sp61)) :=
  propLogic48 _ _ _ Shared03.fact413 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact561 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic48 _ _ _ Shared03.fact403 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact562 : ¬(T2Space (sp61)) :=
  propLogic48 _ _ _ Shared03.fact414 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact563 : TopologyByExample.DSpace (sp61) :=
  propLogic46 _ _ _ Shared03.fact399 fact424 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact564 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic46 _ _ _ Shared03.fact415 fact428 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact565 : TopologyByExample.SoberSpace (sp61) :=
  propLogic46 _ _ _ Shared03.fact410 fact427 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact566 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic54 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact567 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic54 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact568 : CompactSpace (sp61) :=
  propLogic46 _ _ _ Shared03.fact393 fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact569 : PrespectralSpace (sp61) :=
  propLogic46 _ _ _ Shared03.fact394 fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact570 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic48 _ _ _ Shared03.fact405 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact571 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic48 _ _ _ Shared03.fact416 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact572 : ¬(Finite (sp61)) :=
  propLogic48 _ _ _ Shared03.fact400 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact573 : ¬(Countable (sp61)) :=
  propLogic54 _ _ _ fact141 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact574 : BaireSpace (sp61) :=
  propLogic46 _ _ _ Shared03.fact390 fact407 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact575 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic52 _ _ _ Shared00.fact1053 («conditional_rule.sum-t-d» (X := (sp68)) (Y := (sp57)))
private theorem fact576 : ¬(T1Space (sp10)) :=
  propLogic52 _ _ _ Shared00.fact1056 («conditional_rule.sum-t1» (X := (sp68)) (Y := (sp57)))
private theorem fact577 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic52 _ _ _ Shared00.fact1041 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := (sp57)))
private theorem fact578 : ¬(T2Space (sp10)) :=
  propLogic52 _ _ _ Shared00.fact1058 («conditional_rule.sum-t2» (X := (sp68)) (Y := (sp57)))
private theorem fact579 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic49 _ _ _ fact523 («conditional_rule.sum-d-space» (X := (sp68)) (Y := (sp57)))
private theorem fact580 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic49 _ _ _ fact525 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := (sp57)))
private theorem fact581 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic49 _ _ _ fact527 («conditional_rule.sum-sober» (X := (sp68)) (Y := (sp57)))
private theorem fact582 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic52 _ _ _ Shared00.fact1005 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := (sp57)))
private theorem fact583 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic47 _ _ _ Shared01.fact1214 fact531 («conditional_rule.sum-scott» (X := (sp68)) (Y := (sp57)))
private theorem fact584 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic52 _ _ _ Shared00.fact1006 («conditional_rule.sum-b-space» (X := (sp68)) (Y := (sp57)))
private theorem fact585 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic49 _ _ _ fact535 («conditional_rule.sum-c-space» (X := (sp68)) (Y := (sp57)))
private theorem fact586 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic47 _ _ _ Shared00.fact1032 fact537 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := (sp57)))
private theorem fact587 : ¬(CompactSpace (sp10)) :=
  propLogic52 _ _ _ Shared00.fact1026 («conditional_rule.sum-compact» (X := (sp68)) (Y := (sp57)))
private theorem fact588 : LocallyCompactSpace (sp10) :=
  propLogic47 _ _ _ Shared00.fact1042 fact541 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := (sp57)))
private theorem fact589 : ¬(PrespectralSpace (sp10)) :=
  propLogic52 _ _ _ Shared00.fact1027 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := (sp57)))
private theorem fact590 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic46 _ _ _ Shared03.fact1210 fact167 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact591 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic47 _ _ _ Shared01.fact1205 fact590 («conditional_rule.sum-coherent» (X := (sp68)) (Y := (sp57)))
private theorem fact592 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic52 _ _ _ Shared00.fact1044 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := (sp57)))
private theorem fact593 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic52 _ _ _ Shared00.fact1060 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := (sp57)))
private theorem fact594 : ¬(Finite (sp10)) :=
  propLogic52 _ _ _ Shared00.fact1035 («conditional_rule.sum-finite» (X := (sp68)) (Y := (sp57)))
private theorem fact595 : ¬(Countable (sp10)) :=
  propLogic52 _ _ _ Shared00.fact1034 («conditional_rule.sum-countable» (X := (sp68)) (Y := (sp57)))
private theorem fact596 : ¬(FirstCountableTopology (sp10)) :=
  propLogic49 _ _ _ fact551 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := (sp57)))
private theorem fact597 : ¬(SecondCountableTopology (sp10)) :=
  propLogic52 _ _ _ Shared01.fact1217 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := (sp57)))
private theorem fact598 : BaireSpace (sp10) :=
  propLogic47 _ _ _ Shared01.fact1199 fact555 («conditional_rule.sum-baire» (X := (sp68)) (Y := (sp57)))
private theorem fact599 : T0Space (sp10) :=
  propLogic47 _ _ _ Shared01.fact1221 fact557 («conditional_rule.sum-t0» (X := (sp68)) (Y := (sp57)))
private theorem fact600 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic49 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact601 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic76 _ _ _ fact600 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact602 : ¬(T1Space TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic13 _ _ fact67 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact603 : ¬(T1Space (sp55)) :=
  propLogic49 _ _ _ fact602 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact604 : ¬(T1Space (sp38)) :=
  propLogic76 _ _ _ fact603 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact605 : ¬(Finite TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic13 _ _ fact141 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact606 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic7 _ _ _ fact15 fact605 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact607 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic49 _ _ _ fact606 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact608 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic76 _ _ _ fact607 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact609 : ¬(T2Space TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic13 _ _ fact602 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact610 : ¬(T2Space (sp55)) :=
  propLogic49 _ _ _ fact609 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact611 : ¬(T2Space (sp38)) :=
  propLogic76 _ _ _ fact610 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact612 : TopologyByExample.DSpace (sp55) :=
  propLogic47 _ _ _ Shared03.fact936 fact424 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact613 : TopologyByExample.DSpace (sp38) :=
  propLogic77 _ _ _ Shared02.fact225 fact612 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact614 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic47 _ _ _ Shared03.fact938 fact428 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact615 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic77 _ _ _ Shared02.fact234 fact614 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact616 : TopologyByExample.SoberSpace (sp55) :=
  propLogic47 _ _ _ Shared03.fact937 fact427 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact617 : TopologyByExample.SoberSpace (sp38) :=
  propLogic77 _ _ _ Shared02.fact231 fact616 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact618 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic49 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact619 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic76 _ _ _ fact618 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact620 : TopologyByExample.ScottTopologySpace (sp55) :=
  propLogic47 _ _ _ Shared03.fact946 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact621 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic77 _ _ _ Shared02.fact229 fact620 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact622 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic49 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact623 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic76 _ _ _ fact622 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact624 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic49 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact625 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic76 _ _ _ fact624 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact626 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic47 _ _ _ Shared03.fact1102 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact627 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic77 _ _ _ Shared02.fact222 fact626 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact628 : ¬(CompactSpace (sp38)) :=
  propLogic75 _ _ _ Shared02.fact217 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact629 : LocallyCompactSpace (sp55) :=
  propLogic47 _ _ _ Shared03.fact935 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact630 : LocallyCompactSpace (sp38) :=
  propLogic77 _ _ _ Shared02.fact221 fact629 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact631 : ¬(PrespectralSpace (sp55)) :=
  propLogic52 _ _ _ Shared03.fact1083 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact632 : ¬(PrespectralSpace (sp38)) :=
  propLogic76 _ _ _ fact631 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact633 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic47 _ _ _ Shared03.fact941 fact167 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact634 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic77 _ _ _ Shared02.fact215 fact633 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact635 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic75 _ _ _ Shared02.fact227 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact636 : ¬(TotallySeparatedSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic13 _ _ fact609 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact637 : ¬(ZeroDimensionalSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic33 _ _ _ fact38 fact636 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact638 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic49 _ _ _ fact637 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact639 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic76 _ _ _ fact638 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact640 : ¬(Finite (sp38)) :=
  propLogic75 _ _ _ Shared02.fact216 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact641 : ¬(Countable (sp38)) :=
  propLogic75 _ _ _ Shared02.fact223 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact642 : ¬(FirstCountableTopology (sp55)) :=
  propLogic49 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact643 : ¬(FirstCountableTopology (sp38)) :=
  propLogic76 _ _ _ fact642 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact644 : ¬(SecondCountableTopology (sp38)) :=
  propLogic75 _ _ _ Shared02.fact230 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact645 : BaireSpace (sp55) :=
  propLogic47 _ _ _ Shared03.fact939 fact407 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact646 : BaireSpace (sp38) :=
  propLogic77 _ _ _ Shared02.fact210 fact645 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact647 : T0Space (sp55) :=
  propLogic47 _ _ _ Shared03.fact949 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact648 : T0Space (sp38) :=
  propLogic77 _ _ _ Shared02.fact232 fact647 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact649 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic76 _ _ _ fact518 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact650 : ¬(T1Space (sp57)) :=
  propLogic48 _ _ _ Shared03.fact753 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact651 : ¬(T1Space (sp28)) :=
  propLogic76 _ _ _ fact650 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact652 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic48 _ _ _ Shared02.fact1180 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact653 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic76 _ _ _ fact652 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact654 : ¬(T2Space (sp57)) :=
  propLogic48 _ _ _ Shared02.fact1202 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact655 : ¬(T2Space (sp28)) :=
  propLogic76 _ _ _ fact654 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact656 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic76 _ _ _ fact523 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact657 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic76 _ _ _ fact525 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact658 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic76 _ _ _ fact527 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact659 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic76 _ _ _ fact529 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact660 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic77 _ _ _ Shared03.fact946 fact531 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact661 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic76 _ _ _ fact533 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact662 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic76 _ _ _ fact535 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact663 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic77 _ _ _ Shared03.fact1102 fact537 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact664 : CompactSpace (sp28) :=
  propLogic77 _ _ _ Shared03.fact1094 fact539 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact665 : LocallyCompactSpace (sp28) :=
  propLogic77 _ _ _ Shared03.fact935 fact541 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact666 : ¬(PrespectralSpace (sp28)) :=
  propLogic75 _ _ _ Shared03.fact1083 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact667 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic77 _ _ _ Shared03.fact941 fact590 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact668 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic75 _ _ _ Shared00.fact1308 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact669 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic48 _ _ _ Shared02.fact1206 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact670 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic76 _ _ _ fact669 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact671 : ¬(Finite (sp57)) :=
  propLogic48 _ _ _ Shared02.fact1175 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact672 : ¬(Finite (sp28)) :=
  propLogic76 _ _ _ fact671 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact673 : ¬(Countable (sp28)) :=
  propLogic76 _ _ _ fact549 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact674 : ¬(FirstCountableTopology (sp28)) :=
  propLogic76 _ _ _ fact551 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact675 : ¬(SecondCountableTopology (sp28)) :=
  propLogic76 _ _ _ fact553 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact676 : BaireSpace (sp28) :=
  propLogic77 _ _ _ Shared03.fact939 fact555 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact677 : T0Space (sp28) :=
  propLogic77 _ _ _ Shared03.fact949 fact557 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp57)))
private theorem fact678 : CompactSpace (sp55) :=
  propLogic47 _ _ _ Shared03.fact1094 fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact679 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic52 _ _ _ Shared00.fact1308 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact680 : ¬(Finite (sp55)) :=
  propLogic49 _ _ _ fact605 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact681 : ¬(Countable (sp55)) :=
  propLogic49 _ _ _ fact141 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact682 : ¬(SecondCountableTopology (sp55)) :=
  propLogic49 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact683 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic76 _ _ _ fact518 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact684 : ¬(T1Space (sp41)) :=
  propLogic76 _ _ _ fact650 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact685 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic76 _ _ _ fact652 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact686 : ¬(T2Space (sp41)) :=
  propLogic76 _ _ _ fact654 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact687 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic76 _ _ _ fact523 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact688 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic76 _ _ _ fact525 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact689 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic76 _ _ _ fact527 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact690 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic76 _ _ _ fact529 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact691 : TopologyByExample.ScottTopologySpace (sp41) :=
  propLogic77 _ _ _ Shared02.fact229 fact531 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact692 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic76 _ _ _ fact533 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact693 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic76 _ _ _ fact535 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact694 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic77 _ _ _ Shared02.fact222 fact537 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact695 : ¬(CompactSpace (sp41)) :=
  propLogic75 _ _ _ Shared02.fact217 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact696 : LocallyCompactSpace (sp41) :=
  propLogic77 _ _ _ Shared02.fact221 fact541 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact697 : PrespectralSpace (sp41) :=
  propLogic77 _ _ _ Shared02.fact218 fact543 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact698 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic77 _ _ _ Shared02.fact215 fact590 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact699 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic75 _ _ _ Shared02.fact227 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact700 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic76 _ _ _ fact669 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact701 : ¬(Finite (sp41)) :=
  propLogic75 _ _ _ Shared02.fact216 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact702 : ¬(Countable (sp41)) :=
  propLogic75 _ _ _ Shared02.fact223 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact703 : ¬(FirstCountableTopology (sp41)) :=
  propLogic76 _ _ _ fact551 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact704 : ¬(SecondCountableTopology (sp41)) :=
  propLogic75 _ _ _ Shared02.fact230 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact705 : BaireSpace (sp41) :=
  propLogic77 _ _ _ Shared02.fact210 fact555 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact706 : T0Space (sp41) :=
  propLogic77 _ _ _ Shared02.fact232 fact557 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact707 : ¬(TopologyByExample.TDSpace (sp67)) :=
  propLogic49 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact708 : ¬(T1Space (sp67)) :=
  propLogic49 _ _ _ fact602 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact709 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic49 _ _ _ fact606 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact710 : ¬(T2Space (sp67)) :=
  propLogic49 _ _ _ fact609 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact711 : TopologyByExample.DSpace (sp67) :=
  propLogic47 _ _ _ Shared02.fact225 fact424 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact712 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic47 _ _ _ Shared02.fact234 fact428 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact713 : TopologyByExample.SoberSpace (sp67) :=
  propLogic47 _ _ _ Shared02.fact231 fact427 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact714 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic49 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact715 : TopologyByExample.ScottTopologySpace (sp67) :=
  propLogic47 _ _ _ Shared02.fact229 fact8 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact716 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic49 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact717 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic49 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact718 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic47 _ _ _ Shared02.fact222 fact18 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact719 : ¬(CompactSpace (sp67)) :=
  propLogic52 _ _ _ Shared02.fact217 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact720 : LocallyCompactSpace (sp67) :=
  propLogic47 _ _ _ Shared02.fact221 fact17 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact721 : PrespectralSpace (sp67) :=
  propLogic47 _ _ _ Shared02.fact218 fact16 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact722 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic47 _ _ _ Shared02.fact215 fact167 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact723 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic52 _ _ _ Shared02.fact227 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact724 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic49 _ _ _ fact637 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact725 : ¬(Finite (sp67)) :=
  propLogic52 _ _ _ Shared02.fact216 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact726 : ¬(Countable (sp67)) :=
  propLogic52 _ _ _ Shared02.fact223 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact727 : ¬(FirstCountableTopology (sp67)) :=
  propLogic49 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact728 : ¬(SecondCountableTopology (sp67)) :=
  propLogic52 _ _ _ Shared02.fact230 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact729 : BaireSpace (sp67) :=
  propLogic47 _ _ _ Shared02.fact210 fact407 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact730 : T0Space (sp67) :=
  propLogic47 _ _ _ Shared02.fact232 fact38 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact731 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic76 _ _ _ fact518 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact732 : ¬(T1Space (sp15)) :=
  propLogic75 _ _ _ Shared02.fact287 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact733 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic75 _ _ _ Shared02.fact271 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact734 : ¬(T2Space (sp15)) :=
  propLogic75 _ _ _ Shared02.fact289 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact735 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic76 _ _ _ fact523 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact736 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic76 _ _ _ fact525 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact737 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic76 _ _ _ fact527 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact738 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic76 _ _ _ fact529 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact739 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic77 _ _ _ Shared02.fact276 fact531 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact740 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic76 _ _ _ fact533 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact741 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic76 _ _ _ fact535 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact742 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic77 _ _ _ Shared02.fact259 fact537 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact743 : CompactSpace (sp15) :=
  propLogic77 _ _ _ Shared02.fact250 fact539 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact744 : LocallyCompactSpace (sp15) :=
  propLogic77 _ _ _ Shared02.fact272 fact541 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact745 : PrespectralSpace (sp15) :=
  propLogic77 _ _ _ Shared02.fact254 fact543 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact746 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic77 _ _ _ Shared02.fact248 fact590 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact747 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic75 _ _ _ Shared02.fact263 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact748 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic75 _ _ _ Shared02.fact300 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact749 : ¬(Finite (sp15)) :=
  propLogic75 _ _ _ Shared02.fact264 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact750 : ¬(Countable (sp15)) :=
  propLogic75 _ _ _ Shared02.fact261 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact751 : ¬(FirstCountableTopology (sp15)) :=
  propLogic76 _ _ _ fact551 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact752 : ¬(SecondCountableTopology (sp15)) :=
  propLogic75 _ _ _ Shared02.fact278 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact753 : BaireSpace (sp15) :=
  propLogic77 _ _ _ Shared02.fact244 fact555 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact754 : T0Space (sp15) :=
  propLogic77 _ _ _ Shared02.fact286 fact557 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp57)))
private theorem fact755 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic54 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact756 : ¬(T1Space (sp45)) :=
  propLogic48 _ _ _ Shared02.fact287 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact757 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic48 _ _ _ Shared02.fact271 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact758 : ¬(T2Space (sp45)) :=
  propLogic48 _ _ _ Shared02.fact289 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact759 : TopologyByExample.DSpace (sp45) :=
  propLogic46 _ _ _ Shared02.fact262 fact424 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact760 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic46 _ _ _ Shared02.fact293 fact428 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact761 : TopologyByExample.SoberSpace (sp45) :=
  propLogic46 _ _ _ Shared02.fact281 fact427 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact762 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic54 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact763 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic46 _ _ _ Shared02.fact276 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact764 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic54 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact765 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic54 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact766 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic46 _ _ _ Shared02.fact259 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact767 : CompactSpace (sp45) :=
  propLogic46 _ _ _ Shared02.fact250 fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact768 : LocallyCompactSpace (sp45) :=
  propLogic46 _ _ _ Shared02.fact272 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact769 : PrespectralSpace (sp45) :=
  propLogic46 _ _ _ Shared02.fact254 fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact770 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic46 _ _ _ Shared02.fact248 fact167 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact771 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic48 _ _ _ Shared02.fact263 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact772 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic48 _ _ _ Shared02.fact300 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact773 : ¬(Finite (sp45)) :=
  propLogic48 _ _ _ Shared02.fact264 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact774 : ¬(Countable (sp45)) :=
  propLogic48 _ _ _ Shared02.fact261 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact775 : ¬(FirstCountableTopology (sp45)) :=
  propLogic54 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact776 : ¬(SecondCountableTopology (sp45)) :=
  propLogic48 _ _ _ Shared02.fact278 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact777 : BaireSpace (sp45) :=
  propLogic46 _ _ _ Shared02.fact244 fact407 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact778 : T0Space (sp45) :=
  propLogic46 _ _ _ Shared02.fact286 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact779 : TopologicalSpace.NoetherianSpace (sp57) :=
  propLogic46 _ _ _ Shared03.fact1209 fact15 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact780 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic52 _ _ _ Shared01.fact1000 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact781 : ¬(T1Space (sp4)) :=
  propLogic52 _ _ _ Shared01.fact1003 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact782 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic52 _ _ _ Shared01.fact995 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact783 : ¬(T2Space (sp4)) :=
  propLogic52 _ _ _ Shared01.fact1005 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact784 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic52 _ _ _ Shared01.fact976 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact785 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic52 _ _ _ Shared01.fact979 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact786 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic52 _ _ _ Shared01.fact982 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact787 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic47 _ _ _ Shared02.fact1167 Shared03.fact1103 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp64)))
private theorem fact788 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic47 _ _ _ Shared01.fact988 fact787 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact789 : ¬(CompactSpace (sp4)) :=
  propLogic52 _ _ _ Shared01.fact983 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact790 : LocallyCompactSpace (sp35) :=
  propLogic47 _ _ _ Shared02.fact1166 Shared03.fact1116 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp64)))
private theorem fact791 : LocallyCompactSpace (sp4) :=
  propLogic47 _ _ _ Shared01.fact996 fact790 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact792 : ¬(PrespectralSpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact1097 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp64)))
private theorem fact793 : ¬(PrespectralSpace (sp4)) :=
  propLogic49 _ _ _ fact792 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact794 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic52 _ _ _ Shared01.fact997 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact795 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic52 _ _ _ Shared01.fact1008 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact796 : ¬(Finite (sp4)) :=
  propLogic52 _ _ _ Shared01.fact990 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact797 : ¬(Countable (sp4)) :=
  propLogic52 _ _ _ Shared01.fact989 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact798 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic76 _ _ _ Shared03.fact1132 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact799 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic76 _ _ _ fact798 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact800 : ¬(T1Space (sp32)) :=
  propLogic76 _ _ _ fact415 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact801 : ¬(T1Space (sp17)) :=
  propLogic76 _ _ _ fact800 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact802 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic76 _ _ _ fact418 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact803 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic76 _ _ _ fact802 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact804 : ¬(T2Space (sp32)) :=
  propLogic76 _ _ _ fact421 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact805 : ¬(T2Space (sp17)) :=
  propLogic76 _ _ _ fact804 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact806 : TopologyByExample.DSpace (sp32) :=
  propLogic77 _ _ _ Shared03.fact1298 Shared03.fact1122 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact807 : TopologyByExample.DSpace (sp17) :=
  propLogic77 _ _ _ Shared02.fact225 fact806 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact808 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic77 _ _ _ Shared03.fact1305 fact430 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact809 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic77 _ _ _ Shared02.fact234 fact808 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact810 : TopologyByExample.SoberSpace (sp32) :=
  propLogic77 _ _ _ Shared03.fact1301 fact429 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact811 : TopologyByExample.SoberSpace (sp17) :=
  propLogic77 _ _ _ Shared02.fact231 fact810 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact812 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic76 _ _ _ Shared03.fact1081 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact813 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic76 _ _ _ fact812 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact814 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic77 _ _ _ Shared03.fact372 Shared03.fact1123 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact815 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic77 _ _ _ Shared02.fact229 fact814 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact816 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic76 _ _ _ Shared03.fact1085 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact817 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic76 _ _ _ fact816 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact818 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic75 _ _ _ Shared03.fact1191 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact819 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic76 _ _ _ fact818 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact820 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic77 _ _ _ Shared03.fact1201 Shared03.fact1103 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact821 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic77 _ _ _ Shared02.fact222 fact820 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact822 : ¬(CompactSpace (sp17)) :=
  propLogic75 _ _ _ Shared02.fact217 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact823 : LocallyCompactSpace (sp32) :=
  propLogic77 _ _ _ Shared03.fact1200 Shared03.fact1116 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact824 : LocallyCompactSpace (sp17) :=
  propLogic77 _ _ _ Shared02.fact221 fact823 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact825 : ¬(PrespectralSpace (sp32)) :=
  propLogic76 _ _ _ Shared03.fact1097 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact826 : ¬(PrespectralSpace (sp17)) :=
  propLogic76 _ _ _ fact825 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact827 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic76 _ _ _ Shared03.fact1090 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact828 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic76 _ _ _ fact827 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact829 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic75 _ _ _ Shared02.fact227 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact830 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic76 _ _ _ fact445 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact831 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic76 _ _ _ fact830 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact832 : ¬(Finite (sp17)) :=
  propLogic75 _ _ _ Shared02.fact216 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact833 : ¬(Countable (sp17)) :=
  propLogic75 _ _ _ Shared02.fact223 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact834 : FirstCountableTopology (sp32) :=
  propLogic77 _ _ _ Shared03.fact368 Shared03.fact1112 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact835 : FirstCountableTopology (sp17) :=
  propLogic77 _ _ _ Shared02.fact226 fact834 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact836 : ¬(SecondCountableTopology (sp17)) :=
  propLogic75 _ _ _ Shared02.fact230 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact837 : BaireSpace (sp32) :=
  propLogic77 _ _ _ Shared03.fact1206 Shared03.fact1088 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact838 : BaireSpace (sp17) :=
  propLogic77 _ _ _ Shared02.fact210 fact837 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact839 : T0Space (sp32) :=
  propLogic77 _ _ _ Shared03.fact382 Shared03.fact1134 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact840 : T0Space (sp17) :=
  propLogic77 _ _ _ Shared02.fact232 fact839 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact841 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact1132 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp64)))
private theorem fact842 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic76 _ _ _ fact841 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact843 : ¬(T1Space (sp35)) :=
  propLogic52 _ _ _ Shared03.fact753 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp64)))
private theorem fact844 : ¬(T1Space (sp21)) :=
  propLogic76 _ _ _ fact843 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact845 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic52 _ _ _ Shared02.fact1180 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp64)))
private theorem fact846 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic76 _ _ _ fact845 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact847 : ¬(T2Space (sp35)) :=
  propLogic52 _ _ _ Shared02.fact1202 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp64)))
private theorem fact848 : ¬(T2Space (sp21)) :=
  propLogic76 _ _ _ fact847 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact849 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic76 _ _ _ Shared02.fact1220 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact850 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic76 _ _ _ Shared02.fact1242 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact851 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic76 _ _ _ Shared02.fact1236 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact852 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic49 _ _ _ Shared03.fact1081 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp64)))
private theorem fact853 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic76 _ _ _ fact852 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact854 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic77 _ _ _ Shared02.fact229 Shared02.fact1230 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact855 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact1085 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp64)))
private theorem fact856 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic76 _ _ _ fact855 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact857 : TopologyByExample.CSpace (sp35) :=
  propLogic47 _ _ _ Shared01.fact383 Shared03.fact1121 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp64)))
private theorem fact858 : TopologyByExample.CSpace (sp21) :=
  propLogic77 _ _ _ Shared02.fact211 fact857 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact859 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic77 _ _ _ Shared02.fact222 fact787 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact860 : ¬(CompactSpace (sp21)) :=
  propLogic75 _ _ _ Shared02.fact217 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact861 : LocallyCompactSpace (sp21) :=
  propLogic77 _ _ _ Shared02.fact221 fact790 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact862 : ¬(PrespectralSpace (sp21)) :=
  propLogic76 _ _ _ fact792 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact863 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic76 _ _ _ Shared02.fact1218 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact864 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic75 _ _ _ Shared02.fact227 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact865 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic52 _ _ _ Shared02.fact1206 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp64)))
private theorem fact866 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic76 _ _ _ fact865 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact867 : ¬(Finite (sp21)) :=
  propLogic75 _ _ _ Shared02.fact216 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact868 : ¬(Countable (sp21)) :=
  propLogic75 _ _ _ Shared02.fact223 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact869 : FirstCountableTopology (sp21) :=
  propLogic77 _ _ _ Shared02.fact226 Shared02.fact1225 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact870 : ¬(SecondCountableTopology (sp21)) :=
  propLogic75 _ _ _ Shared02.fact230 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact871 : BaireSpace (sp21) :=
  propLogic77 _ _ _ Shared02.fact210 Shared02.fact1215 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact872 : T0Space (sp21) :=
  propLogic77 _ _ _ Shared02.fact232 Shared02.fact1240 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp35)))
private theorem fact873 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic76 _ _ _ Shared03.fact1132 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact874 : ¬(T1Space (sp51)) :=
  propLogic76 _ _ _ fact415 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact875 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic76 _ _ _ fact418 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact876 : ¬(T2Space (sp51)) :=
  propLogic76 _ _ _ fact421 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact877 : TopologyByExample.DSpace (sp51) :=
  propLogic77 _ _ _ Shared02.fact225 Shared03.fact1122 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact878 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic77 _ _ _ Shared02.fact234 fact430 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact879 : TopologyByExample.SoberSpace (sp51) :=
  propLogic77 _ _ _ Shared02.fact231 fact429 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact880 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic76 _ _ _ Shared03.fact1081 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact881 : TopologyByExample.ScottTopologySpace (sp51) :=
  propLogic77 _ _ _ Shared02.fact229 Shared03.fact1123 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact882 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic76 _ _ _ Shared03.fact1085 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact883 : TopologyByExample.CSpace (sp51) :=
  propLogic77 _ _ _ Shared02.fact211 Shared03.fact1121 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact884 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic77 _ _ _ Shared02.fact222 Shared03.fact1103 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact885 : ¬(CompactSpace (sp51)) :=
  propLogic75 _ _ _ Shared02.fact217 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact886 : LocallyCompactSpace (sp51) :=
  propLogic77 _ _ _ Shared02.fact221 Shared03.fact1116 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact887 : ¬(PrespectralSpace (sp51)) :=
  propLogic76 _ _ _ Shared03.fact1097 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact888 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic76 _ _ _ Shared03.fact1090 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact889 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic75 _ _ _ Shared02.fact227 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact890 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic76 _ _ _ fact445 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact891 : ¬(Finite (sp51)) :=
  propLogic75 _ _ _ Shared02.fact216 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact892 : ¬(Countable (sp51)) :=
  propLogic75 _ _ _ Shared02.fact223 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact893 : FirstCountableTopology (sp51) :=
  propLogic77 _ _ _ Shared02.fact226 Shared03.fact1112 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact894 : ¬(SecondCountableTopology (sp51)) :=
  propLogic75 _ _ _ Shared02.fact230 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact895 : BaireSpace (sp51) :=
  propLogic77 _ _ _ Shared02.fact210 Shared03.fact1088 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact896 : T0Space (sp51) :=
  propLogic77 _ _ _ Shared02.fact232 Shared03.fact1134 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp64)))
private theorem fact897 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic49 _ _ _ fact798 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact898 : ¬(T1Space (sp5)) :=
  propLogic52 _ _ _ Shared02.fact287 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact899 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic52 _ _ _ Shared02.fact271 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact900 : ¬(T2Space (sp5)) :=
  propLogic52 _ _ _ Shared02.fact289 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact901 : TopologyByExample.DSpace (sp5) :=
  propLogic47 _ _ _ Shared02.fact262 fact806 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact902 : TopologyByExample.WellFilteredSpace (sp5) :=
  propLogic47 _ _ _ Shared02.fact293 fact808 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact903 : TopologyByExample.SoberSpace (sp5) :=
  propLogic47 _ _ _ Shared02.fact281 fact810 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact904 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic49 _ _ _ fact812 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact905 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic47 _ _ _ Shared02.fact276 fact814 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact906 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic49 _ _ _ fact816 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact907 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic49 _ _ _ fact818 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact908 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic47 _ _ _ Shared02.fact259 fact820 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact909 : CompactSpace (sp32) :=
  propLogic77 _ _ _ Shared03.fact1237 Shared03.fact1095 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact910 : CompactSpace (sp5) :=
  propLogic47 _ _ _ Shared02.fact250 fact909 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact911 : LocallyCompactSpace (sp5) :=
  propLogic47 _ _ _ Shared02.fact272 fact823 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact912 : ¬(PrespectralSpace (sp5)) :=
  propLogic49 _ _ _ fact825 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact913 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic49 _ _ _ fact827 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact914 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic52 _ _ _ Shared02.fact263 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact915 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic52 _ _ _ Shared02.fact300 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact916 : ¬(Finite (sp5)) :=
  propLogic52 _ _ _ Shared02.fact264 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact917 : ¬(Countable (sp5)) :=
  propLogic52 _ _ _ Shared02.fact261 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact918 : FirstCountableTopology (sp5) :=
  propLogic47 _ _ _ Shared02.fact266 fact834 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact919 : ¬(SecondCountableTopology (sp5)) :=
  propLogic52 _ _ _ Shared02.fact278 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact920 : BaireSpace (sp5) :=
  propLogic47 _ _ _ Shared02.fact244 fact837 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact921 : T0Space (sp5) :=
  propLogic47 _ _ _ Shared02.fact286 fact839 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp32)))
private theorem fact922 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic75 _ _ _ Shared03.fact1131 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact923 : ¬(T1Space (sp26)) :=
  propLogic76 _ _ _ Shared00.fact669 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact924 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic76 _ _ _ Shared00.fact654 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact925 : ¬(T2Space (sp26)) :=
  propLogic76 _ _ _ Shared00.fact671 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact926 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic76 _ _ _ Shared00.fact644 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact927 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic76 _ _ _ Shared00.fact672 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact928 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic76 _ _ _ Shared00.fact662 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact929 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic75 _ _ _ Shared03.fact1078 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact930 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic76 _ _ _ Shared00.fact658 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact931 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic75 _ _ _ Shared03.fact1084 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact932 : TopologyByExample.CSpace (sp26) :=
  propLogic77 _ _ _ Shared03.fact934 Shared00.fact626 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact933 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic77 _ _ _ Shared03.fact1102 Shared00.fact639 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact934 : CompactSpace (sp26) :=
  propLogic77 _ _ _ Shared03.fact1094 Shared00.fact631 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact935 : LocallyCompactSpace (sp26) :=
  propLogic77 _ _ _ Shared03.fact935 Shared00.fact655 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact936 : ¬(PrespectralSpace (sp26)) :=
  propLogic75 _ _ _ Shared03.fact1083 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact937 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic76 _ _ _ Shared00.fact628 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact938 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic76 _ _ _ Shared00.fact657 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact939 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic76 _ _ _ Shared00.fact679 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact940 : ¬(Finite (sp26)) :=
  propLogic76 _ _ _ Shared00.fact647 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact941 : ¬(Countable (sp26)) :=
  propLogic76 _ _ _ Shared00.fact642 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact942 : FirstCountableTopology (sp26) :=
  propLogic77 _ _ _ Shared03.fact944 Shared00.fact650 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact943 : ¬(SecondCountableTopology (sp26)) :=
  propLogic76 _ _ _ Shared00.fact660 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact944 : BaireSpace (sp26) :=
  propLogic77 _ _ _ Shared03.fact939 Shared00.fact624 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact945 : T0Space (sp26) :=
  propLogic77 _ _ _ Shared03.fact949 Shared00.fact667 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact946 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic49 _ _ _ Shared03.fact1132 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact947 : ¬(T1Space (sp24)) :=
  propLogic52 _ _ _ Shared02.fact287 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact948 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic52 _ _ _ Shared02.fact271 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact949 : ¬(T2Space (sp24)) :=
  propLogic52 _ _ _ Shared02.fact289 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact950 : TopologyByExample.DSpace (sp24) :=
  propLogic47 _ _ _ Shared02.fact262 Shared03.fact1122 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact951 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic47 _ _ _ Shared02.fact293 fact430 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact952 : TopologyByExample.SoberSpace (sp24) :=
  propLogic47 _ _ _ Shared02.fact281 fact429 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact953 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic49 _ _ _ Shared03.fact1081 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact954 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic47 _ _ _ Shared02.fact276 Shared03.fact1123 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact955 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic49 _ _ _ Shared03.fact1085 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact956 : TopologyByExample.CSpace (sp24) :=
  propLogic47 _ _ _ Shared02.fact247 Shared03.fact1121 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact957 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic47 _ _ _ Shared02.fact259 Shared03.fact1103 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact958 : CompactSpace (sp24) :=
  propLogic47 _ _ _ Shared02.fact250 Shared03.fact1095 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact959 : LocallyCompactSpace (sp24) :=
  propLogic47 _ _ _ Shared02.fact272 Shared03.fact1116 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact960 : ¬(PrespectralSpace (sp24)) :=
  propLogic49 _ _ _ Shared03.fact1097 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact961 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic49 _ _ _ Shared03.fact1090 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact962 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic52 _ _ _ Shared02.fact263 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact963 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic52 _ _ _ Shared02.fact300 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact964 : ¬(Finite (sp24)) :=
  propLogic52 _ _ _ Shared02.fact264 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact965 : ¬(Countable (sp24)) :=
  propLogic52 _ _ _ Shared02.fact261 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact966 : FirstCountableTopology (sp24) :=
  propLogic47 _ _ _ Shared02.fact266 Shared03.fact1112 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact967 : ¬(SecondCountableTopology (sp24)) :=
  propLogic52 _ _ _ Shared02.fact278 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact968 : BaireSpace (sp24) :=
  propLogic47 _ _ _ Shared02.fact244 Shared03.fact1088 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact969 : T0Space (sp24) :=
  propLogic47 _ _ _ Shared02.fact286 Shared03.fact1134 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp64)))
private theorem fact970 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic52 _ _ _ Shared00.fact1053 («conditional_rule.sum-t-d» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact971 : ¬(T1Space (sp11)) :=
  propLogic52 _ _ _ Shared00.fact1056 («conditional_rule.sum-t1» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact972 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic52 _ _ _ Shared00.fact1041 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact973 : ¬(T2Space (sp11)) :=
  propLogic52 _ _ _ Shared00.fact1058 («conditional_rule.sum-t2» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact974 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic52 _ _ _ Shared00.fact1005 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact975 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic52 _ _ _ Shared00.fact1006 («conditional_rule.sum-b-space» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact976 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic49 _ _ _ Shared02.fact1247 («conditional_rule.sum-c-space» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact977 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic47 _ _ _ Shared00.fact1032 Shared02.fact1254 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact978 : ¬(CompactSpace (sp11)) :=
  propLogic52 _ _ _ Shared00.fact1026 («conditional_rule.sum-compact» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact979 : LocallyCompactSpace (sp11) :=
  propLogic47 _ _ _ Shared00.fact1042 Shared02.fact1259 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact980 : ¬(PrespectralSpace (sp11)) :=
  propLogic52 _ _ _ Shared00.fact1027 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact981 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic52 _ _ _ Shared00.fact1044 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact982 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic52 _ _ _ Shared00.fact1060 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact983 : ¬(Finite (sp11)) :=
  propLogic52 _ _ _ Shared00.fact1035 («conditional_rule.sum-finite» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact984 : ¬(Countable (sp11)) :=
  propLogic52 _ _ _ Shared00.fact1034 («conditional_rule.sum-countable» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact985 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact1228 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact986 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic76 _ _ _ fact985 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact987 : ¬(T1Space (sp56)) :=
  propLogic49 _ _ _ Shared03.fact1302 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact988 : ¬(T1Space (sp40)) :=
  propLogic76 _ _ _ fact987 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact989 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact1300 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact990 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic76 _ _ _ fact989 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact991 : ¬(T2Space (sp56)) :=
  propLogic49 _ _ _ Shared03.fact1303 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact992 : ¬(T2Space (sp40)) :=
  propLogic76 _ _ _ fact991 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact993 : TopologyByExample.DSpace (sp56) :=
  propLogic47 _ _ _ Shared03.fact936 Shared03.fact1298 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact994 : TopologyByExample.DSpace (sp40) :=
  propLogic77 _ _ _ Shared02.fact225 fact993 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact995 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic47 _ _ _ Shared03.fact938 Shared03.fact1305 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact996 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic77 _ _ _ Shared02.fact234 fact995 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact997 : TopologyByExample.SoberSpace (sp56) :=
  propLogic47 _ _ _ Shared03.fact937 Shared03.fact1301 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact998 : TopologyByExample.SoberSpace (sp40) :=
  propLogic77 _ _ _ Shared02.fact231 fact997 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact999 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic49 _ _ _ Shared03.fact1229 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1000 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic76 _ _ _ fact999 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1001 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic47 _ _ _ Shared03.fact946 Shared03.fact372 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1002 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic77 _ _ _ Shared02.fact229 fact1001 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1003 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact1231 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1004 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic76 _ _ _ fact1003 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1005 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact1191 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1006 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic76 _ _ _ fact1005 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1007 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic47 _ _ _ Shared03.fact1102 Shared03.fact1201 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1008 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic77 _ _ _ Shared02.fact222 fact1007 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1009 : ¬(CompactSpace (sp40)) :=
  propLogic75 _ _ _ Shared02.fact217 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1010 : LocallyCompactSpace (sp56) :=
  propLogic47 _ _ _ Shared03.fact935 Shared03.fact1200 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1011 : LocallyCompactSpace (sp40) :=
  propLogic77 _ _ _ Shared02.fact221 fact1010 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1012 : ¬(PrespectralSpace (sp56)) :=
  propLogic52 _ _ _ Shared03.fact1083 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1013 : ¬(PrespectralSpace (sp40)) :=
  propLogic76 _ _ _ fact1012 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1014 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic47 _ _ _ Shared03.fact941 Shared03.fact358 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1015 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic77 _ _ _ Shared02.fact215 fact1014 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1016 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic75 _ _ _ Shared02.fact227 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1017 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic49 _ _ _ Shared03.fact1306 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1018 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic76 _ _ _ fact1017 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1019 : ¬(Finite (sp40)) :=
  propLogic75 _ _ _ Shared02.fact216 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1020 : ¬(Countable (sp40)) :=
  propLogic75 _ _ _ Shared02.fact223 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1021 : FirstCountableTopology (sp56) :=
  propLogic47 _ _ _ Shared03.fact944 Shared03.fact368 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1022 : FirstCountableTopology (sp40) :=
  propLogic77 _ _ _ Shared02.fact226 fact1021 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1023 : ¬(SecondCountableTopology (sp40)) :=
  propLogic75 _ _ _ Shared02.fact230 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1024 : BaireSpace (sp56) :=
  propLogic47 _ _ _ Shared03.fact939 Shared03.fact1206 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1025 : BaireSpace (sp40) :=
  propLogic77 _ _ _ Shared02.fact210 fact1024 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1026 : T0Space (sp56) :=
  propLogic47 _ _ _ Shared03.fact949 Shared03.fact382 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1027 : T0Space (sp40) :=
  propLogic77 _ _ _ Shared02.fact232 fact1026 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1028 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic52 _ _ _ Shared03.fact1131 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1029 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic76 _ _ _ fact1028 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1030 : ¬(T1Space (sp58)) :=
  propLogic49 _ _ _ Shared03.fact753 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1031 : ¬(T1Space (sp44)) :=
  propLogic76 _ _ _ fact1030 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1032 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic49 _ _ _ Shared02.fact1180 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1033 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic76 _ _ _ fact1032 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1034 : ¬(T2Space (sp58)) :=
  propLogic49 _ _ _ Shared02.fact1202 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1035 : ¬(T2Space (sp44)) :=
  propLogic76 _ _ _ fact1034 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1036 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic49 _ _ _ Shared03.fact737 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1037 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic76 _ _ _ fact1036 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1038 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic49 _ _ _ Shared03.fact747 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1039 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic76 _ _ _ fact1038 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1040 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic49 _ _ _ Shared03.fact748 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1041 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic76 _ _ _ fact1040 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1042 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic52 _ _ _ Shared03.fact1078 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1043 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic76 _ _ _ fact1042 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1044 : TopologyByExample.ScottTopologySpace (sp58) :=
  propLogic47 _ _ _ Shared03.fact946 Shared03.fact1217 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1045 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic77 _ _ _ Shared02.fact229 fact1044 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1046 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic52 _ _ _ Shared03.fact1084 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1047 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic76 _ _ _ fact1046 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1048 : TopologyByExample.CSpace (sp58) :=
  propLogic47 _ _ _ Shared03.fact934 Shared01.fact383 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1049 : TopologyByExample.CSpace (sp44) :=
  propLogic77 _ _ _ Shared02.fact211 fact1048 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1050 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic47 _ _ _ Shared03.fact1102 Shared02.fact1167 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1051 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic77 _ _ _ Shared02.fact222 fact1050 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1052 : ¬(CompactSpace (sp44)) :=
  propLogic75 _ _ _ Shared02.fact217 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1053 : LocallyCompactSpace (sp58) :=
  propLogic47 _ _ _ Shared03.fact935 Shared02.fact1166 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1054 : LocallyCompactSpace (sp44) :=
  propLogic77 _ _ _ Shared02.fact221 fact1053 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1055 : ¬(PrespectralSpace (sp58)) :=
  propLogic52 _ _ _ Shared03.fact1083 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1056 : ¬(PrespectralSpace (sp44)) :=
  propLogic76 _ _ _ fact1055 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1057 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic47 _ _ _ Shared03.fact941 Shared03.fact1210 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1058 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic77 _ _ _ Shared02.fact215 fact1057 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1059 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic75 _ _ _ Shared02.fact227 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1060 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic49 _ _ _ Shared02.fact1206 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1061 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic76 _ _ _ fact1060 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1062 : ¬(Finite (sp44)) :=
  propLogic75 _ _ _ Shared02.fact216 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1063 : ¬(Countable (sp44)) :=
  propLogic75 _ _ _ Shared02.fact223 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1064 : FirstCountableTopology (sp58) :=
  propLogic47 _ _ _ Shared03.fact944 Shared03.fact740 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1065 : FirstCountableTopology (sp44) :=
  propLogic77 _ _ _ Shared02.fact226 fact1064 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1066 : ¬(SecondCountableTopology (sp44)) :=
  propLogic75 _ _ _ Shared02.fact230 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1067 : BaireSpace (sp58) :=
  propLogic47 _ _ _ Shared03.fact939 Shared03.fact732 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1068 : BaireSpace (sp44) :=
  propLogic77 _ _ _ Shared02.fact210 fact1067 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1069 : T0Space (sp58) :=
  propLogic47 _ _ _ Shared03.fact949 Shared03.fact746 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1070 : T0Space (sp44) :=
  propLogic77 _ _ _ Shared02.fact232 fact1069 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1071 : TopologyByExample.DSpace (sp68) :=
  propLogic47 _ _ _ Shared02.fact225 Shared03.fact936 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1072 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic47 _ _ _ Shared02.fact234 Shared03.fact938 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1073 : TopologyByExample.SoberSpace (sp68) :=
  propLogic47 _ _ _ Shared02.fact231 Shared03.fact937 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1074 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic49 _ _ _ fact985 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1075 : ¬(T1Space (sp14)) :=
  propLogic52 _ _ _ Shared02.fact287 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1076 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic52 _ _ _ Shared02.fact271 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1077 : ¬(T2Space (sp14)) :=
  propLogic52 _ _ _ Shared02.fact289 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1078 : TopologyByExample.DSpace (sp14) :=
  propLogic47 _ _ _ Shared02.fact262 fact993 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1079 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic47 _ _ _ Shared02.fact293 fact995 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1080 : TopologyByExample.SoberSpace (sp14) :=
  propLogic47 _ _ _ Shared02.fact281 fact997 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1081 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic49 _ _ _ fact999 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1082 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic47 _ _ _ Shared02.fact276 fact1001 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1083 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic49 _ _ _ fact1003 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1084 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic49 _ _ _ fact1005 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1085 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic47 _ _ _ Shared02.fact259 fact1007 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1086 : CompactSpace (sp56) :=
  propLogic47 _ _ _ Shared03.fact1094 Shared03.fact1237 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1087 : CompactSpace (sp14) :=
  propLogic47 _ _ _ Shared02.fact250 fact1086 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1088 : LocallyCompactSpace (sp14) :=
  propLogic47 _ _ _ Shared02.fact272 fact1010 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1089 : ¬(PrespectralSpace (sp14)) :=
  propLogic49 _ _ _ fact1012 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1090 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic47 _ _ _ Shared02.fact248 fact1014 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1091 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic52 _ _ _ Shared02.fact263 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1092 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic52 _ _ _ Shared02.fact300 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1093 : ¬(Finite (sp14)) :=
  propLogic52 _ _ _ Shared02.fact264 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1094 : ¬(Countable (sp14)) :=
  propLogic52 _ _ _ Shared02.fact261 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1095 : FirstCountableTopology (sp14) :=
  propLogic47 _ _ _ Shared02.fact266 fact1021 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1096 : ¬(SecondCountableTopology (sp14)) :=
  propLogic52 _ _ _ Shared02.fact278 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1097 : BaireSpace (sp14) :=
  propLogic47 _ _ _ Shared02.fact244 fact1024 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1098 : T0Space (sp14) :=
  propLogic47 _ _ _ Shared02.fact286 fact1026 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact1099 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic52 _ _ _ Shared03.fact1131 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1100 : ¬(T1Space (sp53)) :=
  propLogic49 _ _ _ Shared03.fact514 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1101 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic49 _ _ _ Shared03.fact502 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1102 : ¬(T2Space (sp53)) :=
  propLogic49 _ _ _ Shared03.fact516 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1103 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic49 _ _ _ Shared03.fact492 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1104 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic49 _ _ _ Shared03.fact501 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1105 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic49 _ _ _ Shared03.fact508 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1106 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic52 _ _ _ Shared03.fact1078 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1107 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic49 _ _ _ Shared03.fact494 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1108 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic52 _ _ _ Shared03.fact1084 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1109 : TopologyByExample.CSpace (sp53) :=
  propLogic47 _ _ _ Shared03.fact934 Shared03.fact473 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1110 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic47 _ _ _ Shared03.fact1102 Shared03.fact487 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1111 : CompactSpace (sp53) :=
  propLogic47 _ _ _ Shared03.fact1094 Shared03.fact480 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1112 : LocallyCompactSpace (sp53) :=
  propLogic47 _ _ _ Shared03.fact935 Shared03.fact486 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1113 : ¬(PrespectralSpace (sp53)) :=
  propLogic52 _ _ _ Shared03.fact1083 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1114 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic47 _ _ _ Shared03.fact941 Shared01.fact233 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1115 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic52 _ _ _ Shared00.fact1308 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1116 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic49 _ _ _ Shared03.fact524 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1117 : ¬(Finite (sp53)) :=
  propLogic49 _ _ _ Shared03.fact495 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1118 : ¬(Countable (sp53)) :=
  propLogic49 _ _ _ Shared03.fact490 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1119 : FirstCountableTopology (sp53) :=
  propLogic47 _ _ _ Shared03.fact944 Shared03.fact497 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1120 : ¬(SecondCountableTopology (sp53)) :=
  propLogic49 _ _ _ Shared03.fact506 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1121 : BaireSpace (sp53) :=
  propLogic47 _ _ _ Shared03.fact939 Shared02.fact650 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1122 : T0Space (sp53) :=
  propLogic47 _ _ _ Shared03.fact949 Shared03.fact500 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1123 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic54 _ _ _ Shared03.fact1131 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1124 : ¬(T1Space (sp47)) :=
  propLogic48 _ _ _ Shared02.fact287 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1125 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic48 _ _ _ Shared02.fact271 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1126 : ¬(T2Space (sp47)) :=
  propLogic48 _ _ _ Shared02.fact289 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1127 : TopologyByExample.DSpace (sp47) :=
  propLogic46 _ _ _ Shared02.fact262 Shared03.fact936 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1128 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic46 _ _ _ Shared02.fact293 Shared03.fact938 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1129 : TopologyByExample.SoberSpace (sp47) :=
  propLogic46 _ _ _ Shared02.fact281 Shared03.fact937 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1130 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic54 _ _ _ Shared03.fact1078 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1131 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic46 _ _ _ Shared02.fact276 Shared03.fact946 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1132 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic54 _ _ _ Shared03.fact1084 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1133 : TopologyByExample.CSpace (sp47) :=
  propLogic46 _ _ _ Shared02.fact247 Shared03.fact934 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1134 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic46 _ _ _ Shared02.fact259 Shared03.fact1102 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1135 : CompactSpace (sp47) :=
  propLogic46 _ _ _ Shared02.fact250 Shared03.fact1094 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1136 : LocallyCompactSpace (sp47) :=
  propLogic46 _ _ _ Shared02.fact272 Shared03.fact935 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1137 : ¬(PrespectralSpace (sp47)) :=
  propLogic54 _ _ _ Shared03.fact1083 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1138 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic46 _ _ _ Shared02.fact248 Shared03.fact941 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1139 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic48 _ _ _ Shared02.fact263 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1140 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic48 _ _ _ Shared02.fact300 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1141 : ¬(Finite (sp47)) :=
  propLogic48 _ _ _ Shared02.fact264 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1142 : ¬(Countable (sp47)) :=
  propLogic48 _ _ _ Shared02.fact261 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1143 : FirstCountableTopology (sp47) :=
  propLogic46 _ _ _ Shared02.fact266 Shared03.fact944 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1144 : ¬(SecondCountableTopology (sp47)) :=
  propLogic48 _ _ _ Shared02.fact278 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1145 : BaireSpace (sp47) :=
  propLogic46 _ _ _ Shared02.fact244 Shared03.fact939 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1146 : T0Space (sp47) :=
  propLogic46 _ _ _ Shared02.fact286 Shared03.fact949 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1147 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic48 _ _ _ Shared02.fact1148 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact1148 : ¬(T1Space (sp2)) :=
  propLogic48 _ _ _ Shared02.fact1150 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact1149 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic48 _ _ _ Shared02.fact1143 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact1150 : ¬(T2Space (sp2)) :=
  propLogic48 _ _ _ Shared02.fact1151 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact1151 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic48 _ _ _ Shared02.fact1132 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact1152 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic48 _ _ _ Shared02.fact1133 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact1153 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic48 _ _ _ Shared02.fact1137 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact1154 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic46 _ _ _ Shared02.fact1140 fact787 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact1155 : ¬(CompactSpace (sp2)) :=
  propLogic48 _ _ _ Shared02.fact1138 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact1156 : LocallyCompactSpace (sp2) :=
  propLogic46 _ _ _ Shared02.fact1144 fact790 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact1157 : ¬(PrespectralSpace (sp2)) :=
  propLogic54 _ _ _ fact792 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact1158 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic48 _ _ _ Shared02.fact1145 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact1159 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic48 _ _ _ Shared02.fact1152 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact1160 : ¬(Finite (sp2)) :=
  propLogic48 _ _ _ Shared02.fact1141 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact1161 : ¬(Countable (sp35)) :=
  propLogic49 _ _ _ fact475 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp64)))
private theorem fact1162 : ¬(Countable (sp2)) :=
  propLogic54 _ _ _ fact1161 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp35)))
private theorem fact1163 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic49 _ _ _ fact798 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1164 : ¬(T1Space (sp9)) :=
  propLogic52 _ _ _ Shared03.fact228 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1165 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic52 _ _ _ Shared03.fact218 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1166 : ¬(T2Space (sp9)) :=
  propLogic52 _ _ _ Shared03.fact229 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1167 : TopologyByExample.DSpace (sp9) :=
  propLogic47 _ _ _ Shared03.fact212 fact806 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1168 : TopologyByExample.WellFilteredSpace (sp9) :=
  propLogic47 _ _ _ Shared03.fact230 fact808 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1169 : TopologyByExample.SoberSpace (sp9) :=
  propLogic47 _ _ _ Shared03.fact224 fact810 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1170 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic49 _ _ _ fact812 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1171 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic47 _ _ _ Shared03.fact222 fact814 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1172 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic49 _ _ _ fact816 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1173 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic49 _ _ _ fact818 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1174 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic47 _ _ _ Shared03.fact63 fact820 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1175 : ¬(CompactSpace (sp9)) :=
  propLogic52 _ _ _ Shared03.fact52 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1176 : LocallyCompactSpace (sp9) :=
  propLogic47 _ _ _ Shared03.fact62 fact823 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1177 : ¬(PrespectralSpace (sp9)) :=
  propLogic49 _ _ _ fact825 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1178 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic49 _ _ _ fact827 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1179 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic52 _ _ _ Shared03.fact109 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1180 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic52 _ _ _ Shared03.fact217 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1181 : ¬(Finite (sp9)) :=
  propLogic52 _ _ _ Shared03.fact213 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1182 : ¬(Countable (sp32)) :=
  propLogic76 _ _ _ fact475 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact1183 : ¬(Countable (sp9)) :=
  propLogic49 _ _ _ fact1182 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1184 : FirstCountableTopology (sp9) :=
  propLogic47 _ _ _ Shared03.fact214 fact834 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1185 : SecondCountableTopology (sp32) :=
  propLogic77 _ _ _ Shared03.fact367 Shared02.fact1233 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact1186 : SecondCountableTopology (sp9) :=
  propLogic47 _ _ _ Shared03.fact223 fact1185 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1187 : BaireSpace (sp9) :=
  propLogic47 _ _ _ Shared03.fact206 fact837 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1188 : T0Space (sp9) :=
  propLogic47 _ _ _ Shared03.fact133 fact839 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1189 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic49 _ _ _ fact841 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1190 : ¬(T1Space (sp12)) :=
  propLogic52 _ _ _ Shared03.fact228 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1191 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic52 _ _ _ Shared03.fact218 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1192 : ¬(T2Space (sp12)) :=
  propLogic52 _ _ _ Shared03.fact229 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1193 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic49 _ _ _ Shared02.fact1220 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1194 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic49 _ _ _ Shared02.fact1242 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1195 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic49 _ _ _ Shared02.fact1236 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1196 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic49 _ _ _ fact852 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1197 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic47 _ _ _ Shared03.fact222 Shared02.fact1230 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1198 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic49 _ _ _ fact855 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1199 : TopologyByExample.CSpace (sp12) :=
  propLogic47 _ _ _ Shared03.fact208 fact857 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1200 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic47 _ _ _ Shared03.fact63 fact787 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1201 : ¬(CompactSpace (sp12)) :=
  propLogic52 _ _ _ Shared03.fact52 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1202 : LocallyCompactSpace (sp12) :=
  propLogic47 _ _ _ Shared03.fact62 fact790 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1203 : ¬(PrespectralSpace (sp12)) :=
  propLogic49 _ _ _ fact792 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1204 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic49 _ _ _ Shared02.fact1218 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1205 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic52 _ _ _ Shared03.fact109 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1206 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic52 _ _ _ Shared03.fact217 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1207 : ¬(Finite (sp12)) :=
  propLogic52 _ _ _ Shared03.fact213 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1208 : ¬(Countable (sp12)) :=
  propLogic49 _ _ _ fact1161 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1209 : FirstCountableTopology (sp12) :=
  propLogic47 _ _ _ Shared03.fact214 Shared02.fact1225 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1210 : SecondCountableTopology (sp12) :=
  propLogic47 _ _ _ Shared03.fact223 Shared02.fact1234 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1211 : BaireSpace (sp12) :=
  propLogic47 _ _ _ Shared03.fact206 Shared02.fact1215 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1212 : T0Space (sp12) :=
  propLogic47 _ _ _ Shared03.fact133 Shared02.fact1240 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp35)))
private theorem fact1213 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic49 _ _ _ Shared03.fact1132 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1214 : ¬(T1Space (sp39)) :=
  propLogic52 _ _ _ Shared03.fact228 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1215 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic52 _ _ _ Shared03.fact218 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1216 : ¬(T2Space (sp39)) :=
  propLogic52 _ _ _ Shared03.fact229 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1217 : TopologyByExample.DSpace (sp39) :=
  propLogic47 _ _ _ Shared03.fact212 Shared03.fact1122 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1218 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic47 _ _ _ Shared03.fact230 fact430 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1219 : TopologyByExample.SoberSpace (sp39) :=
  propLogic47 _ _ _ Shared03.fact224 fact429 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1220 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic49 _ _ _ Shared03.fact1081 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1221 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic47 _ _ _ Shared03.fact222 Shared03.fact1123 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1222 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic49 _ _ _ Shared03.fact1085 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1223 : TopologyByExample.CSpace (sp39) :=
  propLogic47 _ _ _ Shared03.fact208 Shared03.fact1121 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1224 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic47 _ _ _ Shared03.fact63 Shared03.fact1103 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1225 : ¬(CompactSpace (sp39)) :=
  propLogic52 _ _ _ Shared03.fact52 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1226 : LocallyCompactSpace (sp39) :=
  propLogic47 _ _ _ Shared03.fact62 Shared03.fact1116 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1227 : ¬(PrespectralSpace (sp39)) :=
  propLogic49 _ _ _ Shared03.fact1097 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1228 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic49 _ _ _ Shared03.fact1090 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1229 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic52 _ _ _ Shared03.fact109 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1230 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic52 _ _ _ Shared03.fact217 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1231 : ¬(Finite (sp39)) :=
  propLogic52 _ _ _ Shared03.fact213 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1232 : ¬(Countable (sp39)) :=
  propLogic49 _ _ _ fact475 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1233 : FirstCountableTopology (sp39) :=
  propLogic47 _ _ _ Shared03.fact214 Shared03.fact1112 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1234 : SecondCountableTopology (sp39) :=
  propLogic47 _ _ _ Shared03.fact223 Shared02.fact1233 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1235 : BaireSpace (sp39) :=
  propLogic47 _ _ _ Shared03.fact206 Shared03.fact1088 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1236 : T0Space (sp39) :=
  propLogic47 _ _ _ Shared03.fact133 Shared03.fact1134 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1237 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic76 _ _ _ fact841 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp35)))
private theorem fact1238 : ¬(T1Space (sp8)) :=
  propLogic76 _ _ _ fact843 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp35)))
private theorem fact1239 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic76 _ _ _ fact845 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp35)))
private theorem fact1240 : ¬(T2Space (sp8)) :=
  propLogic76 _ _ _ fact847 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp35)))
private theorem fact1241 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic76 _ _ _ fact852 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp35)))
private theorem fact1242 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic76 _ _ _ fact855 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp35)))
private theorem fact1243 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic75 _ _ _ Shared03.fact1191 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp35)))
private theorem fact1244 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic77 _ _ _ Shared03.fact1201 fact787 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp35)))
private theorem fact1245 : LocallyCompactSpace (sp8) :=
  propLogic77 _ _ _ Shared03.fact1200 fact790 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp35)))
private theorem fact1246 : ¬(PrespectralSpace (sp8)) :=
  propLogic76 _ _ _ fact792 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp35)))
private theorem fact1247 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact1118 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp64)))
private theorem fact1248 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic76 _ _ _ fact1247 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp35)))
private theorem fact1249 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic76 _ _ _ fact865 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp35)))
private theorem fact1250 : ¬(Finite (sp35)) :=
  propLogic52 _ _ _ Shared02.fact1175 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp64)))
private theorem fact1251 : ¬(Finite (sp8)) :=
  propLogic76 _ _ _ fact1250 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp35)))
private theorem fact1252 : ¬(Countable (sp8)) :=
  propLogic76 _ _ _ fact1161 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp35)))
private theorem fact1253 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic76 _ _ _ Shared03.fact1118 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact1254 : ¬(Finite (sp32)) :=
  propLogic76 _ _ _ fact483 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp64)))
private theorem fact1255 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic54 _ _ _ Shared03.fact1131 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1256 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic48 _ _ _ fact1255 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1257 : ¬(T1Space (sp63)) :=
  propLogic48 _ _ _ Shared03.fact228 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1258 : ¬(T1Space (sp7)) :=
  propLogic48 _ _ _ fact1257 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1259 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic48 _ _ _ Shared03.fact218 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1260 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic48 _ _ _ fact1259 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1261 : ¬(T2Space (sp63)) :=
  propLogic48 _ _ _ Shared03.fact229 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1262 : ¬(T2Space (sp7)) :=
  propLogic48 _ _ _ fact1261 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1263 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic54 _ _ _ Shared03.fact1078 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1264 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic48 _ _ _ fact1263 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1265 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic54 _ _ _ Shared03.fact1084 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1266 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic48 _ _ _ fact1265 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1267 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic54 _ _ _ Shared02.fact1247 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1268 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic46 _ _ _ Shared03.fact63 Shared03.fact1102 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1269 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic46 _ _ _ fact1268 Shared02.fact1254 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1270 : ¬(CompactSpace (sp63)) :=
  propLogic48 _ _ _ Shared03.fact52 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1271 : ¬(CompactSpace (sp7)) :=
  propLogic48 _ _ _ fact1270 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1272 : LocallyCompactSpace (sp63) :=
  propLogic46 _ _ _ Shared03.fact62 Shared03.fact935 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1273 : LocallyCompactSpace (sp7) :=
  propLogic46 _ _ _ fact1272 Shared02.fact1259 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1274 : ¬(PrespectralSpace (sp63)) :=
  propLogic54 _ _ _ Shared03.fact1083 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1275 : ¬(PrespectralSpace (sp7)) :=
  propLogic48 _ _ _ fact1274 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1276 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic48 _ _ _ Shared03.fact109 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1277 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic48 _ _ _ fact1276 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1278 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic48 _ _ _ Shared03.fact217 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1279 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic48 _ _ _ fact1278 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1280 : ¬(Finite (sp63)) :=
  propLogic48 _ _ _ Shared03.fact213 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1281 : ¬(Finite (sp7)) :=
  propLogic48 _ _ _ fact1280 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1282 : ¬(Countable (sp63)) :=
  propLogic54 _ _ _ Shared03.fact1077 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1283 : ¬(Countable (sp7)) :=
  propLogic48 _ _ _ fact1282 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1284 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic49 _ _ _ fact985 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1285 : ¬(T1Space (sp31)) :=
  propLogic52 _ _ _ Shared03.fact228 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1286 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic52 _ _ _ Shared03.fact218 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1287 : ¬(T2Space (sp31)) :=
  propLogic52 _ _ _ Shared03.fact229 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1288 : TopologyByExample.DSpace (sp31) :=
  propLogic47 _ _ _ Shared03.fact212 fact993 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1289 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic47 _ _ _ Shared03.fact230 fact995 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1290 : TopologyByExample.SoberSpace (sp31) :=
  propLogic47 _ _ _ Shared03.fact224 fact997 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1291 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic49 _ _ _ fact999 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1292 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic47 _ _ _ Shared03.fact222 fact1001 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1293 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic49 _ _ _ fact1003 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1294 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic49 _ _ _ fact1005 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1295 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic47 _ _ _ Shared03.fact63 fact1007 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1296 : ¬(CompactSpace (sp31)) :=
  propLogic52 _ _ _ Shared03.fact52 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1297 : LocallyCompactSpace (sp31) :=
  propLogic47 _ _ _ Shared03.fact62 fact1010 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1298 : ¬(PrespectralSpace (sp31)) :=
  propLogic49 _ _ _ fact1012 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1299 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic47 _ _ _ Shared03.fact209 fact1014 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1300 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic52 _ _ _ Shared03.fact109 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1301 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic52 _ _ _ Shared03.fact217 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1302 : ¬(Finite (sp31)) :=
  propLogic52 _ _ _ Shared03.fact213 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1303 : ¬(Countable (sp56)) :=
  propLogic52 _ _ _ Shared03.fact1077 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1304 : ¬(Countable (sp31)) :=
  propLogic49 _ _ _ fact1303 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1305 : FirstCountableTopology (sp31) :=
  propLogic47 _ _ _ Shared03.fact214 fact1021 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1306 : SecondCountableTopology (sp56) :=
  propLogic47 _ _ _ Shared03.fact943 Shared03.fact367 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1307 : SecondCountableTopology (sp31) :=
  propLogic47 _ _ _ Shared03.fact223 fact1306 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1308 : BaireSpace (sp31) :=
  propLogic47 _ _ _ Shared03.fact206 fact1024 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1309 : T0Space (sp31) :=
  propLogic47 _ _ _ Shared03.fact133 fact1026 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact1310 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic49 _ _ _ fact1028 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1311 : ¬(T1Space (sp34)) :=
  propLogic52 _ _ _ Shared03.fact228 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1312 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic52 _ _ _ Shared03.fact218 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1313 : ¬(T2Space (sp34)) :=
  propLogic52 _ _ _ Shared03.fact229 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1314 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic49 _ _ _ fact1036 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1315 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic49 _ _ _ fact1038 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1316 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic49 _ _ _ fact1040 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1317 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic49 _ _ _ fact1042 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1318 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic47 _ _ _ Shared03.fact222 fact1044 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1319 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic49 _ _ _ fact1046 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1320 : TopologyByExample.CSpace (sp34) :=
  propLogic47 _ _ _ Shared03.fact208 fact1048 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1321 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic47 _ _ _ Shared03.fact63 fact1050 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1322 : ¬(CompactSpace (sp34)) :=
  propLogic52 _ _ _ Shared03.fact52 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1323 : LocallyCompactSpace (sp34) :=
  propLogic47 _ _ _ Shared03.fact62 fact1053 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1324 : ¬(PrespectralSpace (sp34)) :=
  propLogic49 _ _ _ fact1055 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1325 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic47 _ _ _ Shared03.fact209 fact1057 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1326 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic52 _ _ _ Shared03.fact109 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1327 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic52 _ _ _ Shared03.fact217 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1328 : ¬(Finite (sp34)) :=
  propLogic52 _ _ _ Shared03.fact213 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1329 : ¬(Countable (sp58)) :=
  propLogic52 _ _ _ Shared03.fact1077 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1330 : ¬(Countable (sp34)) :=
  propLogic49 _ _ _ fact1329 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1331 : FirstCountableTopology (sp34) :=
  propLogic47 _ _ _ Shared03.fact214 fact1064 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1332 : SecondCountableTopology (sp58) :=
  propLogic47 _ _ _ Shared03.fact943 Shared03.fact744 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1333 : SecondCountableTopology (sp34) :=
  propLogic47 _ _ _ Shared03.fact223 fact1332 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1334 : BaireSpace (sp34) :=
  propLogic47 _ _ _ Shared03.fact206 fact1067 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1335 : T0Space (sp34) :=
  propLogic47 _ _ _ Shared03.fact133 fact1069 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp58)))
private theorem fact1336 : TopologyByExample.DSpace (sp63) :=
  propLogic46 _ _ _ Shared03.fact212 Shared03.fact936 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1337 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic46 _ _ _ Shared03.fact230 Shared03.fact938 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1338 : TopologyByExample.SoberSpace (sp63) :=
  propLogic46 _ _ _ Shared03.fact224 Shared03.fact937 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1339 : TopologyByExample.CSpace (sp63) :=
  propLogic46 _ _ _ Shared03.fact208 Shared03.fact934 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1340 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic76 _ _ _ Shared02.fact1263 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1341 : ¬(T1Space (sp29)) :=
  propLogic76 _ _ _ Shared02.fact1265 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1342 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic76 _ _ _ Shared02.fact1258 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1343 : ¬(T2Space (sp29)) :=
  propLogic76 _ _ _ Shared02.fact1266 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1344 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic76 _ _ _ Shared02.fact1244 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1345 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic76 _ _ _ Shared02.fact1245 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1346 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic76 _ _ _ Shared02.fact1247 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1347 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic77 _ _ _ Shared03.fact1102 Shared02.fact1254 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1348 : LocallyCompactSpace (sp29) :=
  propLogic77 _ _ _ Shared03.fact935 Shared02.fact1259 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1349 : ¬(PrespectralSpace (sp29)) :=
  propLogic75 _ _ _ Shared03.fact1083 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1350 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic75 _ _ _ Shared00.fact1308 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1351 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic76 _ _ _ Shared02.fact1268 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1352 : ¬(Finite (sp29)) :=
  propLogic76 _ _ _ Shared02.fact1256 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1353 : ¬(Countable (sp29)) :=
  propLogic75 _ _ _ Shared03.fact1077 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1354 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic52 _ _ _ Shared00.fact1308 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1355 : ¬(Finite (sp56)) :=
  propLogic49 _ _ _ Shared03.fact1299 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1356 : CompactSpace (sp58) :=
  propLogic47 _ _ _ Shared03.fact1094 Shared02.fact1251 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1357 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic52 _ _ _ Shared00.fact1308 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1358 : ¬(Finite (sp58)) :=
  propLogic49 _ _ _ Shared02.fact1175 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1359 : ¬(Finite TopologyByExample.UnitIntervalScottSpace) :=
  propLogic13 _ _ Shared03.fact1077 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1360 : TopologyByExample.TDSpace (sp52) :=
  propLogic28 _ _ fact309 («conditional_rule.closed-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1361 : Nonempty (CofiniteTopology ℕ) := by
  have h2744 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2744
  have h2743 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2744
    exact (inferInstance))
  exact h2743
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1362 : Nonempty (sp69) := by
  have h2745 : Nonempty (CofiniteTopology ℕ) := condition1361
  let : Nonempty (CofiniteTopology ℕ) := h2745
  have h2742 : Nonempty (sp69) := inferInstance
  exact h2742
private theorem fact1363 : ¬(T1Space (sp52)) :=
  have _h2746 : Nonempty (sp69) := condition1362
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1364 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h2749 : Nonempty (sp69) := condition1362
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1365 : ¬(T2Space (sp52)) :=
  have _h2752 : Nonempty (sp69) := condition1362
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1366 : TopologyByExample.DSpace (sp52) :=
  propLogic28 _ _ fact313 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1367 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic27 _ _ fact314 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1368 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic27 _ _ fact315 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1369 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic26 _ _ fact316 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1370 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic81 _ _ _ fact317 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1371 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic27 _ _ fact318 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1372 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic27 _ _ fact319 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1373 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic27 _ _ fact322 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1374 : ¬(CompactSpace (sp52)) :=
  propLogic27 _ _ fact324 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1375 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic27 _ _ fact326 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1376 : ¬(PrespectralSpace (sp52)) :=
  propLogic27 _ _ fact328 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1377 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic27 _ _ fact329 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1378 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic27 _ _ fact331 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1379 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h2781 : Nonempty (sp69) := condition1362
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1380 : ¬(Finite (sp52)) :=
  propLogic27 _ _ fact333 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1381 : Countable (sp52) :=
  propLogic28 _ _ fact334 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1382 : FirstCountableTopology (sp52) :=
  propLogic28 _ _ fact336 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1383 : SecondCountableTopology (sp52) :=
  propLogic28 _ _ fact338 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1384 : BaireSpace (sp52) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1385 : T0Space (sp52) :=
  propLogic28 _ _ fact340 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1386 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic27 _ _ fact351 («conditional_rule.closed-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1387 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2799 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2799
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1388 : Nonempty (sp43) := by
  have h2800 : Nonempty TopologyByExample.NatTopScottSpace := condition1387
  let : Nonempty TopologyByExample.NatTopScottSpace := h2800
  have h2798 : Nonempty (sp43) := inferInstance
  exact h2798
private theorem fact1389 : ¬(T1Space (sp23)) :=
  have _h2801 : Nonempty (sp43) := condition1388
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp43)))
private theorem fact1390 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h2804 : Nonempty (sp43) := condition1388
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp43)))
private theorem fact1391 : ¬(T2Space (sp23)) :=
  have _h2807 : Nonempty (sp43) := condition1388
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp43)))
private theorem fact1392 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic27 _ _ fact355 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact1393 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic27 _ _ fact356 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact1394 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic27 _ _ fact357 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact1395 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic26 _ _ fact358 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact1396 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic81 _ _ _ fact359 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact1397 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic27 _ _ fact360 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact1398 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic27 _ _ fact361 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact1399 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic28 _ _ fact362 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact1400 : CompactSpace (sp23) :=
  propLogic28 _ _ fact363 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact1401 : LocallyCompactSpace (sp23) :=
  propLogic28 _ _ fact364 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact1402 : PrespectralSpace (sp23) :=
  propLogic28 _ _ fact365 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact1403 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic27 _ _ fact366 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact1404 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic27 _ _ fact367 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact1405 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h2836 : Nonempty (sp43) := condition1388
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact1406 : ¬(Finite (sp23)) :=
  propLogic27 _ _ fact369 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact1407 : Countable (sp23) :=
  propLogic28 _ _ fact370 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact1408 : FirstCountableTopology (sp23) :=
  propLogic28 _ _ fact371 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact1409 : SecondCountableTopology (sp23) :=
  propLogic28 _ _ fact372 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact1410 : BaireSpace (sp23) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact1411 : T0Space (sp23) :=
  propLogic28 _ _ fact374 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact1412 : TopologyByExample.TDSpace (sp50) :=
  propLogic28 _ _ Shared03.fact844 («conditional_rule.closed-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1413 : Nonempty (sp66) := by
  have h2854 : Nonempty TopologyByExample.TwoLimitSequence := condition297
  let : Nonempty TopologyByExample.TwoLimitSequence := h2854
  have h2855 : Nonempty TopologyByExample.NatUpperSpace := condition298
  let : Nonempty TopologyByExample.NatUpperSpace := h2855
  have h2853 : Nonempty (sp66) := inferInstance
  exact h2853
private theorem fact1414 : ¬(T1Space (sp50)) :=
  have _h2856 : Nonempty (sp66) := condition1413
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1415 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h2859 : Nonempty (sp66) := condition1413
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1416 : ¬(T2Space (sp50)) :=
  have _h2862 : Nonempty (sp66) := condition1413
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1417 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic27 _ _ Shared03.fact835 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1418 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic27 _ _ Shared03.fact849 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1419 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic27 _ _ Shared03.fact843 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1420 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic26 _ _ Shared03.fact815 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1421 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic81 _ _ _ Shared03.fact841 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1422 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic27 _ _ Shared03.fact819 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1423 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic27 _ _ Shared03.fact821 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1424 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic28 _ _ Shared03.fact830 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1425 : CompactSpace (sp50) :=
  propLogic28 _ _ Shared03.fact825 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1426 : LocallyCompactSpace (sp50) :=
  propLogic28 _ _ Shared03.fact839 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1427 : PrespectralSpace (sp50) :=
  propLogic28 _ _ Shared03.fact827 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1428 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic27 _ _ Shared03.fact823 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1429 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic27 _ _ fact299 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1430 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h2891 : Nonempty (sp66) := condition1413
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1431 : ¬(Finite (sp50)) :=
  propLogic27 _ _ fact302 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1432 : Countable (sp50) :=
  propLogic28 _ _ Shared03.fact834 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1433 : FirstCountableTopology (sp50) :=
  propLogic28 _ _ Shared03.fact837 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1434 : SecondCountableTopology (sp50) :=
  propLogic28 _ _ Shared03.fact842 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1435 : BaireSpace (sp50) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1436 : T0Space (sp50) :=
  propLogic28 _ _ Shared03.fact846 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1437 : ¬(T1Space (sp65)) :=
  have _h2906 : Nonempty TopologyByExample.TwoLimitSequence := condition297
  have _h2907 : Nonempty TopologyByExample.NatTopScottSpace := condition1387
  propLogic49 _ _ _ Shared03.fact551 («conditional_rule.product-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1438 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h2910 : Nonempty TopologyByExample.TwoLimitSequence := condition297
  have _h2911 : Nonempty TopologyByExample.NatTopScottSpace := condition1387
  propLogic69 _ _ _ Shared02.fact906 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1439 : ¬(T2Space (sp65)) :=
  have _h2914 : Nonempty TopologyByExample.TwoLimitSequence := condition297
  have _h2915 : Nonempty TopologyByExample.NatTopScottSpace := condition1387
  propLogic49 _ _ _ Shared02.fact921 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1440 : CompactSpace (sp65) :=
  propLogic35 _ _ _ Shared03.fact824 Shared03.fact454 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1441 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h2920 : Nonempty TopologyByExample.TwoLimitSequence := condition297
  have _h2921 : Nonempty TopologyByExample.NatTopScottSpace := condition1387
  propLogic52 _ _ _ Shared01.fact1265 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1442 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h2924 : Nonempty TopologyByExample.TwoLimitSequence := condition297
  have _h2925 : Nonempty TopologyByExample.NatTopScottSpace := condition1387
  propLogic49 _ _ _ Shared02.fact925 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1443 : ¬(Finite (sp65)) :=
  have _h2928 : Nonempty TopologyByExample.TwoLimitSequence := condition297
  have _h2929 : Nonempty TopologyByExample.NatTopScottSpace := condition1387
  propLogic49 _ _ _ Shared03.fact93 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1444 : TopologyByExample.ScottTopologySpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.scottTopologySpace
private theorem fact1445 : T0Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.t0Space
private theorem fact1446 : TopologyByExample.WellFilteredSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.wellFilteredSpace
private theorem fact1447 : ¬(TopologyByExample.SoberSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_soberSpace
private theorem fact1448 : ¬(FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic135 _ _ _ _ fact1445 fact1446 fact1447 (fun _ _ _ ↦ «conditional_rule.first-countable-well-filtered-t0-implies-sober» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1449 : ¬(AlexandrovDiscrete TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic2 _ _ fact1448 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1450 : ¬(TopologyByExample.TDSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic23 _ _ _ fact1444 fact1449 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1451 : ¬(T1Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic13 _ _ fact1450 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1452 : ¬(TopologyByExample.CoherentSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_coherentSpace
private theorem fact1453 : ¬(TopologyByExample.KCSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic13 _ _ fact1452 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1454 : ¬(T2Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic13 _ _ fact1447 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1455 : TopologyByExample.DSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo :=
  propLogic6 _ _ _ fact1445 fact1446 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1456 : ¬(LocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic101 _ _ _ _ fact1445 fact1446 fact1447 (fun _ _ _ ↦ «conditional_rule.well-filtered-locally-compact-t0-implies-sober» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1457 : ¬(TopologyByExample.CSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic2 _ _ fact1456 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1458 : ¬(TopologyByExample.BSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic2 _ _ fact1457 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1459 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic101 _ _ _ _ fact1445 fact1446 fact1447 (fun _ _ _ ↦ «conditional_rule.well-filtered-core-compact-t0-implies-sober» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1460 : ¬(CompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_compactSpace
private theorem fact1461 : ¬(PrespectralSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic2 _ _ fact1456 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1462 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic13 _ _ fact1460 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1463 : ¬(TotallySeparatedSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic13 _ _ fact1454 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1464 : ¬(ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic33 _ _ _ fact1445 fact1463 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1465 : ¬(Finite TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic13 _ _ fact1460 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1466 : ¬(Countable TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_countable
private theorem fact1467 : ¬(SecondCountableTopology TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic13 _ _ fact1448 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1468 : BaireSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.baireSpace
private theorem fact1469 : ¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic14 _ _ fact1450 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1470 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic14 _ _ fact1469 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1471 : ¬(T1Space (sp27)) :=
  propLogic13 _ _ fact1470 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp27)))
private theorem fact1472 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic14 _ _ fact1452 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1473 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic14 _ _ fact1472 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1474 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic13 _ _ fact1473 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp27)))
private theorem fact1475 : TopologyByExample.PathPreconnectedSpace (sp27) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1476 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := by
  have h2982 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := inferInstance
  exact h2982
private theorem fact1477 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  have _h2983 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := condition1476
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1478 : ¬(TopologyByExample.ArcConnectedSpace (sp27)) :=
  propLogic12 _ _ fact1477 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1479 : ¬(T2Space (sp27)) :=
  propLogic23 _ _ _ fact1475 fact1478 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp27)))
private theorem fact1480 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic16 _ _ fact1455 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1481 : TopologyByExample.DSpace (sp27) :=
  propLogic16 _ _ fact1480 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1482 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic16 _ _ fact1446 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1483 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic16 _ _ fact1482 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1484 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic14 _ _ fact1447 («conditional_rule.open-extension-sober» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1485 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic14 _ _ fact1484 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1486 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic14 _ _ fact1449 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1487 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic12 _ _ fact1486 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1488 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic16 _ _ fact1444 («conditional_rule.open-extension-scott» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1489 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic18 _ _ _ fact1488 fact1480 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1490 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic14 _ _ fact1458 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1491 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic14 _ _ fact1490 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1492 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic14 _ _ fact1457 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1493 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic14 _ _ fact1492 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1494 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic14 _ _ fact1459 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1495 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic14 _ _ fact1494 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1496 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1497 : CompactSpace (sp27) :=
  propLogic16 _ _ fact1496 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1498 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic14 _ _ fact1456 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1499 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic14 _ _ fact1498 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1500 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic14 _ _ fact1461 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1501 : ¬(PrespectralSpace (sp27)) :=
  propLogic14 _ _ fact1500 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1502 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic14 _ _ fact1462 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1503 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic14 _ _ fact1502 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1504 : LocallyPathConnectedSpace (sp27) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1505 : LocallyConnectedSpace (sp27) :=
  propLogic1 _ _ fact1504 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp27)))
private theorem fact1506 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1507 : CountablyCompactSpace (sp27) :=
  propLogic16 _ _ fact1506 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1508 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic14 _ _ fact1448 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1509 : ¬(FirstCountableTopology (sp27)) :=
  propLogic14 _ _ fact1508 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1510 : ¬(PerfectlyNormalSpace (sp27)) :=
  propLogic25 _ _ _ fact1507 fact1509 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp27)))
private theorem fact1511 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic25 _ _ _ fact1505 fact1510 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp27)))
private theorem fact1512 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic14 _ _ fact1465 («conditional_rule.open-extension-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1513 : ¬(Finite (sp27)) :=
  propLogic14 _ _ fact1512 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1514 : ¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic14 _ _ fact1466 («conditional_rule.open-extension-countable» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1515 : ¬(Countable (sp27)) :=
  propLogic14 _ _ fact1514 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1516 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic14 _ _ fact1467 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1517 : ¬(SecondCountableTopology (sp27)) :=
  propLogic14 _ _ fact1516 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1518 : BaireSpace (sp27) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1519 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic16 _ _ fact1445 («conditional_rule.open-extension-t0» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1520 : T0Space (sp27) :=
  propLogic16 _ _ fact1519 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1521 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic52 _ _ _ Shared02.fact1000 («conditional_rule.sum-t-d» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1522 : ¬(T1Space (sp46)) :=
  propLogic52 _ _ _ Shared02.fact1001 («conditional_rule.sum-t1» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1523 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic52 _ _ _ Shared02.fact1003 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1524 : ¬(T2Space (sp46)) :=
  propLogic52 _ _ _ Shared02.fact1005 («conditional_rule.sum-t2» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1525 : TopologyByExample.DSpace (sp46) :=
  propLogic47 _ _ _ Shared02.fact996 fact1455 («conditional_rule.sum-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1526 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic47 _ _ _ Shared02.fact995 fact1446 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1527 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic49 _ _ _ fact1447 («conditional_rule.sum-sober» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1528 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic52 _ _ _ Shared02.fact983 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1529 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic47 _ _ _ Shared02.fact999 fact1444 («conditional_rule.sum-scott» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1530 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic52 _ _ _ Shared02.fact987 («conditional_rule.sum-b-space» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1531 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic52 _ _ _ Shared02.fact986 («conditional_rule.sum-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1532 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic52 _ _ _ Shared02.fact984 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1533 : ¬(CompactSpace (sp46)) :=
  propLogic52 _ _ _ Shared02.fact991 («conditional_rule.sum-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1534 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic52 _ _ _ Shared02.fact985 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1535 : ¬(PrespectralSpace (sp46)) :=
  propLogic52 _ _ _ Shared02.fact992 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1536 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic49 _ _ _ fact1452 («conditional_rule.sum-coherent» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1537 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic52 _ _ _ Shared02.fact1004 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1538 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic52 _ _ _ Shared02.fact1007 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1539 : ¬(Finite (sp46)) :=
  propLogic52 _ _ _ Shared02.fact997 («conditional_rule.sum-finite» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1540 : ¬(Countable (sp46)) :=
  propLogic52 _ _ _ Shared02.fact982 («conditional_rule.sum-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1541 : ¬(FirstCountableTopology (sp46)) :=
  propLogic49 _ _ _ fact1448 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1542 : ¬(SecondCountableTopology (sp46)) :=
  propLogic49 _ _ _ fact1467 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1543 : ¬(BaireSpace (sp46)) :=
  propLogic52 _ _ _ Shared02.fact988 («conditional_rule.sum-baire» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1544 : T0Space (sp46) :=
  propLogic47 _ _ _ Shared02.fact976 fact1445 («conditional_rule.sum-t0» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1545 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic48 _ _ _ fact1470 («conditional_rule.sum-t-d» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1546 : ¬(T1Space (sp1)) :=
  propLogic48 _ _ _ fact1471 («conditional_rule.sum-t1» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1547 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic48 _ _ _ fact1474 («conditional_rule.sum-kc-space» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1548 : ¬(T2Space (sp1)) :=
  propLogic48 _ _ _ fact1479 («conditional_rule.sum-t2» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1549 : TopologyByExample.DSpace (sp1) :=
  propLogic46 _ _ _ fact1481 Shared01.fact556 («conditional_rule.sum-d-space» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1550 : TopologyByExample.WellFilteredSpace (sp1) :=
  propLogic46 _ _ _ fact1483 Shared01.fact576 («conditional_rule.sum-well-filtered» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1551 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic48 _ _ _ fact1485 («conditional_rule.sum-sober» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1552 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic48 _ _ _ fact1487 («conditional_rule.sum-alexandrov» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1553 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic46 _ _ _ fact1489 Shared01.fact568 («conditional_rule.sum-scott» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1554 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic48 _ _ _ fact1491 («conditional_rule.sum-b-space» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1555 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic48 _ _ _ fact1493 («conditional_rule.sum-c-space» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1556 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic48 _ _ _ fact1495 («conditional_rule.sum-core-compact» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1557 : CompactSpace (sp1) :=
  propLogic46 _ _ _ fact1497 Shared01.fact547 («conditional_rule.sum-compact» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1558 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic48 _ _ _ fact1499 («conditional_rule.sum-locally-compact» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1559 : ¬(PrespectralSpace (sp1)) :=
  propLogic48 _ _ _ fact1501 («conditional_rule.sum-compact-open-basis» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1560 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic48 _ _ _ fact1473 («conditional_rule.sum-coherent» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1561 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic48 _ _ _ fact1503 («conditional_rule.sum-noetherian» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1562 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic48 _ _ _ fact1511 («conditional_rule.sum-zero-dimensional» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1563 : ¬(Finite (sp1)) :=
  propLogic48 _ _ _ fact1513 («conditional_rule.sum-finite» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1564 : ¬(Countable (sp1)) :=
  propLogic48 _ _ _ fact1515 («conditional_rule.sum-countable» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1565 : ¬(FirstCountableTopology (sp1)) :=
  propLogic48 _ _ _ fact1509 («conditional_rule.sum-first-countable» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1566 : ¬(SecondCountableTopology (sp1)) :=
  propLogic48 _ _ _ fact1517 («conditional_rule.sum-second-countable» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1567 : ¬(BaireSpace (sp1)) :=
  propLogic54 _ _ _ Shared01.fact542 («conditional_rule.sum-baire» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1568 : T0Space (sp1) :=
  propLogic46 _ _ _ fact1520 Shared01.fact572 («conditional_rule.sum-t0» (X := (sp27)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1569 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic54 _ _ _ Shared00.fact197 («conditional_rule.sum-t-d» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1570 : ¬(T1Space (sp0)) :=
  propLogic54 _ _ _ Shared00.fact199 («conditional_rule.sum-t1» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1571 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic54 _ _ _ Shared00.fact192 («conditional_rule.sum-kc-space» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1572 : ¬(T2Space (sp0)) :=
  propLogic54 _ _ _ Shared00.fact200 («conditional_rule.sum-t2» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1573 : TopologyByExample.DSpace (sp0) :=
  propLogic46 _ _ _ fact426 Shared00.fact190 («conditional_rule.sum-d-space» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1574 : TopologyByExample.WellFilteredSpace (sp0) :=
  propLogic46 _ _ _ fact432 Shared00.fact201 («conditional_rule.sum-well-filtered» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1575 : TopologyByExample.SoberSpace (sp0) :=
  propLogic46 _ _ _ fact434 Shared00.fact196 («conditional_rule.sum-sober» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1576 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic54 _ _ _ Shared00.fact182 («conditional_rule.sum-alexandrov» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1577 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic46 _ _ _ fact436 Shared00.fact195 («conditional_rule.sum-scott» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1578 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic54 _ _ _ Shared00.fact183 («conditional_rule.sum-b-space» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1579 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic54 _ _ _ Shared00.fact185 («conditional_rule.sum-c-space» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1580 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic54 _ _ _ Shared00.fact188 («conditional_rule.sum-core-compact» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1581 : ¬(CompactSpace (sp0)) :=
  propLogic54 _ _ _ Shared00.fact186 («conditional_rule.sum-compact» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1582 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic54 _ _ _ Shared00.fact193 («conditional_rule.sum-locally-compact» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1583 : ¬(PrespectralSpace (sp0)) :=
  propLogic54 _ _ _ Shared00.fact187 («conditional_rule.sum-compact-open-basis» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1584 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic48 _ _ _ fact443 («conditional_rule.sum-coherent» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1585 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic54 _ _ _ Shared00.fact194 («conditional_rule.sum-noetherian» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1586 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic54 _ _ _ Shared00.fact202 («conditional_rule.sum-zero-dimensional» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1587 : ¬(Finite (sp0)) :=
  propLogic54 _ _ _ Shared00.fact191 («conditional_rule.sum-finite» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1588 : ¬(Countable (sp0)) :=
  propLogic54 _ _ _ Shared00.fact189 («conditional_rule.sum-countable» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1589 : ¬(FirstCountableTopology (sp0)) :=
  propLogic48 _ _ _ fact450 («conditional_rule.sum-first-countable» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1590 : ¬(SecondCountableTopology (sp0)) :=
  propLogic48 _ _ _ fact451 («conditional_rule.sum-second-countable» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1591 : BaireSpace (sp0) :=
  propLogic46 _ _ _ fact452 Shared00.fact184 («conditional_rule.sum-baire» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1592 : T0Space (sp0) :=
  propLogic46 _ _ _ fact453 Shared00.fact198 («conditional_rule.sum-t0» (X := (sp16)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1593 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic52 _ _ _ Shared01.fact571 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1594 : ¬(T1Space (sp13)) :=
  propLogic52 _ _ _ Shared01.fact573 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1595 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic52 _ _ _ Shared01.fact563 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1596 : ¬(T2Space (sp13)) :=
  propLogic52 _ _ _ Shared01.fact574 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1597 : TopologyByExample.DSpace (sp13) :=
  propLogic47 _ _ _ Shared01.fact556 fact563 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1598 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic47 _ _ _ Shared01.fact576 fact564 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1599 : TopologyByExample.SoberSpace (sp13) :=
  propLogic47 _ _ _ Shared01.fact569 fact565 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1600 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic52 _ _ _ Shared01.fact535 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1601 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic47 _ _ _ Shared01.fact568 fact9 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1602 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic52 _ _ _ Shared01.fact540 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1603 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic52 _ _ _ Shared01.fact543 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1604 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic52 _ _ _ Shared01.fact550 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1605 : CompactSpace (sp13) :=
  propLogic47 _ _ _ Shared01.fact547 fact568 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1606 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic52 _ _ _ Shared01.fact564 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1607 : ¬(PrespectralSpace (sp13)) :=
  propLogic52 _ _ _ Shared01.fact549 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1608 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic49 _ _ _ fact25 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1609 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic52 _ _ _ Shared01.fact566 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1610 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic52 _ _ _ Shared01.fact577 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1611 : ¬(Finite (sp13)) :=
  propLogic52 _ _ _ Shared01.fact559 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1612 : ¬(Countable (sp13)) :=
  propLogic52 _ _ _ Shared01.fact551 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1613 : ¬(FirstCountableTopology (sp13)) :=
  propLogic49 _ _ _ fact32 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1614 : ¬(SecondCountableTopology (sp13)) :=
  propLogic49 _ _ _ fact35 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1615 : ¬(BaireSpace (sp13)) :=
  propLogic52 _ _ _ Shared01.fact542 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
private theorem fact1616 : T0Space (sp13) :=
  propLogic47 _ _ _ Shared01.fact572 fact39 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp61)))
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
-- 11001000000000000001000: sum(rationals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (524307 : Nat).testBit i.val) :=
  Core.mk_realises 524307 (dec_true fact257) (dec_true fact258) (dec_false fact259) (dec_false fact260) (dec_true fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_true fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524307 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact280, realises135⟩
-- 10000000000000000001110: sum(rationals, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness421 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact300, fact301, fact303, fact304, fact305, fact306, fact307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises421 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3670017 : Nat).testBit i.val) :=
  Core.mk_realises 3670017 (dec_true fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact300) (dec_false fact301) (dec_false fact303) (dec_true fact304) (dec_true fact305) (dec_true fact306) (dec_false fact307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow421 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670017 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact308, realises421⟩
-- 11001000000000000001110: sum(cofinite-naturals, product(two-limit-sequence, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness424 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) := ⟨fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact322, fact324, fact326, fact328, fact329, fact331, fact332, fact333, fact334, fact336, fact338, fact339⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises424 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))) = (fun i ↦ (3670035 : Nat).testBit i.val) :=
  Core.mk_realises 3670035 (dec_true fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact322) (dec_false fact324) (dec_false fact326) (dec_false fact328) (dec_false fact329) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_true fact334) (dec_true fact336) (dec_true fact338) (dec_false fact339)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow424 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670035 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))), inferInstance, fact340, realises424⟩
-- 11001110000000000001110: product(two-limit-sequence, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness427 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) := ⟨Shared00.fact962, Shared00.fact964, Shared00.fact959, Shared00.fact966, Shared00.fact957, Shared00.fact967, Shared00.fact960, fact341, fact342, fact343, fact344, fact321, fact323, fact325, fact327, Shared00.fact955, fact330, Shared00.fact970, fact345, Shared00.fact956, fact335, fact337, Shared00.fact954⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises427 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (ℚ)) = (fun i ↦ (3670131 : Nat).testBit i.val) :=
  Core.mk_realises 3670131 (dec_true Shared00.fact962) (dec_true Shared00.fact964) (dec_false Shared00.fact959) (dec_false Shared00.fact966) (dec_true Shared00.fact957) (dec_true Shared00.fact967) (dec_true Shared00.fact960) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact321) (dec_false fact323) (dec_false fact325) (dec_false fact327) (dec_false Shared00.fact955) (dec_false fact330) (dec_false Shared00.fact970) (dec_false fact345) (dec_true Shared00.fact956) (dec_true fact335) (dec_true fact337) (dec_false Shared00.fact954)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow427 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670131 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (ℚ)), inferInstance, Shared00.fact963, realises427⟩
-- 00000000000101100001110: sum(nat-top-scott, sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness434 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨Shared00.fact1186, fact346, fact347, fact348, Shared00.fact1164, Shared00.fact1194, Shared00.fact1185, Shared00.fact1132, Shared00.fact1178, Shared00.fact1135, Shared00.fact1138, Shared00.fact1157, Shared00.fact1146, Shared00.fact1172, Shared00.fact1152, Shared00.fact1141, Shared00.fact1175, fact349, Shared00.fact1165, Shared00.fact1161, Shared00.fact1169, Shared00.fact1182, fact350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises434 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3696640 : Nat).testBit i.val) :=
  Core.mk_realises 3696640 (dec_false Shared00.fact1186) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false Shared00.fact1164) (dec_false Shared00.fact1194) (dec_false Shared00.fact1185) (dec_false Shared00.fact1132) (dec_false Shared00.fact1178) (dec_false Shared00.fact1135) (dec_false Shared00.fact1138) (dec_true Shared00.fact1157) (dec_false Shared00.fact1146) (dec_true Shared00.fact1172) (dec_true Shared00.fact1152) (dec_false Shared00.fact1141) (dec_false Shared00.fact1175) (dec_false fact349) (dec_false Shared00.fact1165) (dec_true Shared00.fact1161) (dec_true Shared00.fact1169) (dec_true Shared00.fact1182) (dec_false fact350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow434 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, Shared00.fact1191, realises434⟩
-- 00000000000111100001110: sum(nat-top-scott, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness444 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises444 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3700736 : Nat).testBit i.val) :=
  Core.mk_realises 3700736 (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_true fact362) (dec_true fact363) (dec_true fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_true fact370) (dec_true fact371) (dec_true fact372) (dec_false fact373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow444 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact374, realises444⟩
-- 10000000000111100001110: product(two-limit-sequence, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness445 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact844, Shared03.fact847, Shared03.fact838, Shared03.fact848, Shared03.fact835, Shared03.fact849, Shared03.fact843, Shared03.fact815, Shared03.fact841, Shared03.fact819, Shared03.fact821, Shared03.fact830, Shared03.fact825, Shared03.fact839, Shared03.fact827, Shared03.fact823, fact299, Shared03.fact850, fact302, Shared03.fact834, Shared03.fact837, Shared03.fact842, Shared03.fact820⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises445 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3700737 : Nat).testBit i.val) :=
  Core.mk_realises 3700737 (dec_true Shared03.fact844) (dec_false Shared03.fact847) (dec_false Shared03.fact838) (dec_false Shared03.fact848) (dec_false Shared03.fact835) (dec_false Shared03.fact849) (dec_false Shared03.fact843) (dec_false Shared03.fact815) (dec_false Shared03.fact841) (dec_false Shared03.fact819) (dec_false Shared03.fact821) (dec_true Shared03.fact830) (dec_true Shared03.fact825) (dec_true Shared03.fact839) (dec_true Shared03.fact827) (dec_false Shared03.fact823) (dec_false fact299) (dec_false Shared03.fact850) (dec_false fact302) (dec_true Shared03.fact834) (dec_true Shared03.fact837) (dec_true Shared03.fact842) (dec_false Shared03.fact820)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow445 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700737 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact846, realises445⟩
-- 00000000100101000000001: sum(sum(discrete-reals, nat-two-tops-alexandrov), sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness534 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact384, fact386, fact388, fact390, fact392, fact393, fact395, fact397, fact399, fact400, fact401, fact402, fact403, fact405, fact406, fact409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises534 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (4204800 : Nat).testBit i.val) :=
  Core.mk_realises 4204800 (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact384) (dec_true fact386) (dec_false fact388) (dec_false fact390) (dec_true fact392) (dec_false fact393) (dec_true fact395) (dec_false fact397) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact405) (dec_false fact406) (dec_true fact409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow534 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204800 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact411, realises534⟩
-- 00001110100101000000001: sum(discrete-reals, sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness535 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact412, fact417, fact420, fact423, fact426, fact432, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact447, fact448, fact449, fact450, fact451, fact452⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises535 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (4204912 : Nat).testBit i.val) :=
  Core.mk_realises 4204912 (dec_false fact412) (dec_false fact417) (dec_false fact420) (dec_false fact423) (dec_true fact426) (dec_true fact432) (dec_true fact434) (dec_false fact435) (dec_true fact436) (dec_false fact437) (dec_false fact438) (dec_true fact439) (dec_false fact440) (dec_true fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_true fact452)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow535 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204912 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact453, realises535⟩
-- 00000000100111000000001: sum(nat-two-tops-alexandrov, sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness547 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact467, fact468, fact469, fact470, fact472, fact473, fact474, fact477, fact478, fact480, fact481⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises547 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (4208896 : Nat).testBit i.val) :=
  Core.mk_realises 4208896 (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_true fact462) (dec_false fact463) (dec_false fact464) (dec_true fact465) (dec_true fact467) (dec_true fact468) (dec_false fact469) (dec_false fact470) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact477) (dec_false fact478) (dec_false fact480) (dec_true fact481)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow547 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact482, realises547⟩
-- 00001110100111000000001: sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness548 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact375, fact416, fact419, fact422, fact425, fact431, fact433, fact383, fact385, fact387, fact389, fact391, fact466, fact394, fact396, fact398, fact471, fact446, fact484, fact476, fact404, fact479, fact408⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises548 : Core.studyRow ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (4209008 : Nat).testBit i.val) :=
  Core.mk_realises 4209008 (dec_false fact375) (dec_false fact416) (dec_false fact419) (dec_false fact422) (dec_true fact425) (dec_true fact431) (dec_true fact433) (dec_false fact383) (dec_true fact385) (dec_false fact387) (dec_false fact389) (dec_true fact391) (dec_true fact466) (dec_true fact394) (dec_false fact396) (dec_false fact398) (dec_false fact471) (dec_false fact446) (dec_false fact484) (dec_false fact476) (dec_false fact404) (dec_false fact479) (dec_true fact408)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow548 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact410, realises548⟩
-- 00000000100101100000001: sum(nat-two-tops-alexandrov, sum(two-omega-one-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness560 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises560 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4221184 : Nat).testBit i.val) :=
  Core.mk_realises 4221184 (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_true fact493) (dec_false fact494) (dec_false fact495) (dec_true fact496) (dec_false fact497) (dec_true fact498) (dec_true fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_true fact508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow560 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221184 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact509, realises560⟩
-- 00001110100101100000001: sum(two-omega-one-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness561 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact68, fact510, fact511, fact512, fact513, fact514, fact515, fact77, fact79, fact82, fact84, fact86, fact88, fact90, fact92, fact94, fact96, fact516, fact517, fact100, fact102, fact104, fact507⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises561 : Core.studyRow ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (4221296 : Nat).testBit i.val) :=
  Core.mk_realises 4221296 (dec_false fact68) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_true fact513) (dec_true fact514) (dec_true fact515) (dec_false fact77) (dec_true fact79) (dec_false fact82) (dec_false fact84) (dec_true fact86) (dec_false fact88) (dec_true fact90) (dec_true fact92) (dec_false fact94) (dec_false fact96) (dec_false fact516) (dec_false fact517) (dec_false fact100) (dec_false fact102) (dec_false fact104) (dec_true fact507)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow561 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact107, realises561⟩
-- 00000000100111100000001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness573 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact519, fact520, fact521, fact522, fact524, fact526, fact528, fact530, fact532, fact534, fact536, fact538, fact540, fact542, fact544, fact545, fact546, fact547, fact548, fact550, fact552, fact554, fact556⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises573 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4225280 : Nat).testBit i.val) :=
  Core.mk_realises 4225280 (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact524) (dec_false fact526) (dec_false fact528) (dec_false fact530) (dec_true fact532) (dec_false fact534) (dec_false fact536) (dec_true fact538) (dec_true fact540) (dec_true fact542) (dec_true fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact550) (dec_false fact552) (dec_false fact554) (dec_true fact556)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow573 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact558, realises573⟩
-- 00001110100111100000001: sum(poset-two-zeros, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness574 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact9, fact567, fact13, fact19, fact568, fact22, fact569, fact25, fact570, fact571, fact572, fact573, fact32, fact35, fact574⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises574 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4225392 : Nat).testBit i.val) :=
  Core.mk_realises 4225392 (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_true fact563) (dec_true fact564) (dec_true fact565) (dec_false fact566) (dec_true fact9) (dec_false fact567) (dec_false fact13) (dec_true fact19) (dec_true fact568) (dec_true fact22) (dec_true fact569) (dec_false fact25) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact32) (dec_false fact35) (dec_true fact574)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow574 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact39, realises574⟩
-- 00000000100101010000001: sum(sum(discrete-reals, unit-interval-scott), sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness617 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises617 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4237568 : Nat).testBit i.val) :=
  Core.mk_realises 4237568 (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_true fact583) (dec_false fact584) (dec_false fact585) (dec_true fact586) (dec_false fact587) (dec_true fact588) (dec_false fact589) (dec_true fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_true fact598)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow617 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237568 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact599, realises617⟩
-- 00001110100101010000001: sum(discrete-reals, sum(unit-interval-scott, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness618 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact601, fact604, fact608, fact611, fact613, fact615, fact617, fact619, fact621, fact623, fact625, fact627, fact628, fact630, fact632, fact634, fact635, fact639, fact640, fact641, fact643, fact644, fact646⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises618 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4237680 : Nat).testBit i.val) :=
  Core.mk_realises 4237680 (dec_false fact601) (dec_false fact604) (dec_false fact608) (dec_false fact611) (dec_true fact613) (dec_true fact615) (dec_true fact617) (dec_false fact619) (dec_true fact621) (dec_false fact623) (dec_false fact625) (dec_true fact627) (dec_false fact628) (dec_true fact630) (dec_false fact632) (dec_true fact634) (dec_false fact635) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact643) (dec_false fact644) (dec_true fact646)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow618 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237680 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact648, realises618⟩
-- 00000000100111010000001: sum(unit-interval-scott, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness630 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact649, fact651, fact653, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact670, fact672, fact673, fact674, fact675, fact676⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises630 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4241664 : Nat).testBit i.val) :=
  Core.mk_realises 4241664 (dec_false fact649) (dec_false fact651) (dec_false fact653) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_true fact660) (dec_false fact661) (dec_false fact662) (dec_true fact663) (dec_true fact664) (dec_true fact665) (dec_false fact666) (dec_true fact667) (dec_false fact668) (dec_false fact670) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_true fact676)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow630 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact677, realises630⟩
-- 00001110100111010000001: sum(unit-interval-scott, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness631 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact600, fact603, fact607, fact610, fact612, fact614, fact616, fact618, fact620, fact622, fact624, fact626, fact678, fact629, fact631, fact633, fact679, fact638, fact680, fact681, fact642, fact682, fact645⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises631 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4241776 : Nat).testBit i.val) :=
  Core.mk_realises 4241776 (dec_false fact600) (dec_false fact603) (dec_false fact607) (dec_false fact610) (dec_true fact612) (dec_true fact614) (dec_true fact616) (dec_false fact618) (dec_true fact620) (dec_false fact622) (dec_false fact624) (dec_true fact626) (dec_true fact678) (dec_true fact629) (dec_false fact631) (dec_true fact633) (dec_false fact679) (dec_false fact638) (dec_false fact680) (dec_false fact681) (dec_false fact642) (dec_false fact682) (dec_true fact645)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow631 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact647, realises631⟩
-- 00000000100101110000001: sum(discrete-reals, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness642 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises642 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4253952 : Nat).testBit i.val) :=
  Core.mk_realises 4253952 (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_true fact691) (dec_false fact692) (dec_false fact693) (dec_true fact694) (dec_false fact695) (dec_true fact696) (dec_true fact697) (dec_true fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_true fact705)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow642 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253952 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact706, realises642⟩
-- 00001110100101110000001: sum(discrete-reals, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness643 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises643 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4254064 : Nat).testBit i.val) :=
  Core.mk_realises 4254064 (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_true fact711) (dec_true fact712) (dec_true fact713) (dec_false fact714) (dec_true fact715) (dec_false fact716) (dec_false fact717) (dec_true fact718) (dec_false fact719) (dec_true fact720) (dec_true fact721) (dec_true fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow643 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4254064 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact730, realises643⟩
-- 00000000100111110000001: sum(either-or, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness654 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises654 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4258048 : Nat).testBit i.val) :=
  Core.mk_realises 4258048 (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_true fact739) (dec_false fact740) (dec_false fact741) (dec_true fact742) (dec_true fact743) (dec_true fact744) (dec_true fact745) (dec_true fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_true fact753)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow654 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4258048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact754, realises654⟩
-- 00001110100111110000001: sum(either-or, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness655 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises655 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4258160 : Nat).testBit i.val) :=
  Core.mk_realises 4258160 (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_true fact759) (dec_true fact760) (dec_true fact761) (dec_false fact762) (dec_true fact763) (dec_false fact764) (dec_false fact765) (dec_true fact766) (dec_true fact767) (dec_true fact768) (dec_true fact769) (dec_true fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_true fact777)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow655 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4258160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact778, realises655⟩
-- 00000000100111111000001: sum(nat-two-tops-alexandrov, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness665 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact518, fact650, fact652, fact654, fact523, fact525, fact527, fact529, fact531, fact533, fact535, fact537, fact539, fact541, fact543, fact590, fact779, fact669, fact671, fact549, fact551, fact553, fact555⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises665 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4323584 : Nat).testBit i.val) :=
  Core.mk_realises 4323584 (dec_false fact518) (dec_false fact650) (dec_false fact652) (dec_false fact654) (dec_false fact523) (dec_false fact525) (dec_false fact527) (dec_false fact529) (dec_true fact531) (dec_false fact533) (dec_false fact535) (dec_true fact537) (dec_true fact539) (dec_true fact541) (dec_true fact543) (dec_true fact590) (dec_true fact779) (dec_false fact669) (dec_false fact671) (dec_false fact549) (dec_false fact551) (dec_false fact553) (dec_true fact555)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow665 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact557, realises665⟩
-- 00001110100111111000001: two-omega-one-top-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness666 : (¬(TopologyByExample.TDSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(T1Space TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(T2Space TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (CompactSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (LocallyCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (PrespectralSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(Finite TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(Countable TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (BaireSpace TopologyByExample.TwoOmegaOneTopScottSpace) := ⟨fact67, fact602, fact606, fact609, fact424, fact428, fact427, fact76, fact8, fact81, fact12, fact18, fact130, fact17, fact16, fact167, fact15, fact637, fact605, fact141, fact31, fact34, fact407⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises666 : Core.studyRow (TopologyByExample.TwoOmegaOneTopScottSpace) = (fun i ↦ (4323696 : Nat).testBit i.val) :=
  Core.mk_realises 4323696 (dec_false fact67) (dec_false fact602) (dec_false fact606) (dec_false fact609) (dec_true fact424) (dec_true fact428) (dec_true fact427) (dec_false fact76) (dec_true fact8) (dec_false fact81) (dec_false fact12) (dec_true fact18) (dec_true fact130) (dec_true fact17) (dec_true fact16) (dec_true fact167) (dec_true fact15) (dec_false fact637) (dec_false fact605) (dec_false fact141) (dec_false fact31) (dec_false fact34) (dec_true fact407)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow666 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323696 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TwoOmegaOneTopScottSpace), inferInstance, fact38, realises666⟩
-- 00000000100101000000101: sum(sum(discrete-reals, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness763 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact780, fact781, fact782, fact783, Shared00.fact1252, Shared00.fact1273, Shared00.fact1268, fact784, Shared00.fact1261, fact785, fact786, fact788, fact789, fact791, fact793, Shared00.fact1249, fact794, fact795, fact796, fact797, Shared00.fact1257, Shared00.fact1263, Shared00.fact1247⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises763 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5253376 : Nat).testBit i.val) :=
  Core.mk_realises 5253376 (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false Shared00.fact1252) (dec_false Shared00.fact1273) (dec_false Shared00.fact1268) (dec_false fact784) (dec_true Shared00.fact1261) (dec_false fact785) (dec_false fact786) (dec_true fact788) (dec_false fact789) (dec_true fact791) (dec_false fact793) (dec_false Shared00.fact1249) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_true Shared00.fact1257) (dec_false Shared00.fact1263) (dec_true Shared00.fact1247)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow763 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253376 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, Shared00.fact1271, realises763⟩
-- 00001110100101000000101: sum(discrete-reals, sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness764 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact799, fact801, fact803, fact805, fact807, fact809, fact811, fact813, fact815, fact817, fact819, fact821, fact822, fact824, fact826, fact828, fact829, fact831, fact832, fact833, fact835, fact836, fact838⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises764 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5253488 : Nat).testBit i.val) :=
  Core.mk_realises 5253488 (dec_false fact799) (dec_false fact801) (dec_false fact803) (dec_false fact805) (dec_true fact807) (dec_true fact809) (dec_true fact811) (dec_false fact813) (dec_true fact815) (dec_false fact817) (dec_false fact819) (dec_true fact821) (dec_false fact822) (dec_true fact824) (dec_false fact826) (dec_false fact828) (dec_false fact829) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_true fact835) (dec_false fact836) (dec_true fact838)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow764 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253488 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact840, realises764⟩
-- 00000000101101000000101: sum(discrete-reals, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness766 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact842, fact844, fact846, fact848, fact849, fact850, fact851, fact853, fact854, fact856, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact866, fact867, fact868, fact869, fact870, fact871⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises766 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5254400 : Nat).testBit i.val) :=
  Core.mk_realises 5254400 (dec_false fact842) (dec_false fact844) (dec_false fact846) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact853) (dec_true fact854) (dec_false fact856) (dec_true fact858) (dec_true fact859) (dec_false fact860) (dec_true fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_true fact869) (dec_false fact870) (dec_true fact871)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow766 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5254400 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact872, realises766⟩
-- 00001110101101000000101: sum(discrete-reals, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness767 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises767 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5254512 : Nat).testBit i.val) :=
  Core.mk_realises 5254512 (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_true fact877) (dec_true fact878) (dec_true fact879) (dec_false fact880) (dec_true fact881) (dec_false fact882) (dec_true fact883) (dec_true fact884) (dec_false fact885) (dec_true fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_true fact893) (dec_false fact894) (dec_true fact895)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow767 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5254512 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact896, realises767⟩
-- 00001110100111000000101: sum(either-or, sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness776 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises776 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5257584 : Nat).testBit i.val) :=
  Core.mk_realises 5257584 (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_true fact901) (dec_true fact902) (dec_true fact903) (dec_false fact904) (dec_true fact905) (dec_false fact906) (dec_false fact907) (dec_true fact908) (dec_true fact910) (dec_true fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_true fact918) (dec_false fact919) (dec_true fact920)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow776 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact921, realises776⟩
-- 00000000001111000000101: sum(unit-interval-scott, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness777 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises777 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5258240 : Nat).testBit i.val) :=
  Core.mk_realises 5258240 (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_true fact932) (dec_true fact933) (dec_true fact934) (dec_true fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_true fact942) (dec_false fact943) (dec_true fact944)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow777 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact945, realises777⟩
-- 00001110101111000000101: sum(either-or, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness779 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises779 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5258608 : Nat).testBit i.val) :=
  Core.mk_realises 5258608 (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_true fact950) (dec_true fact951) (dec_true fact952) (dec_false fact953) (dec_true fact954) (dec_false fact955) (dec_true fact956) (dec_true fact957) (dec_true fact958) (dec_true fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_true fact966) (dec_false fact967) (dec_true fact968)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow779 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258608 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact969, realises779⟩
-- 00000000100101010000101: sum(sum(discrete-reals, unit-interval-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness832 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact970, fact971, fact972, fact973, Shared01.fact1209, Shared01.fact1225, Shared01.fact1220, fact974, Shared01.fact1216, fact975, fact976, fact977, fact978, fact979, fact980, Shared01.fact1207, fact981, fact982, fact983, fact984, Shared01.fact1212, Shared01.fact1218, Shared01.fact1201⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises832 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5286144 : Nat).testBit i.val) :=
  Core.mk_realises 5286144 (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false Shared01.fact1209) (dec_false Shared01.fact1225) (dec_false Shared01.fact1220) (dec_false fact974) (dec_true Shared01.fact1216) (dec_false fact975) (dec_false fact976) (dec_true fact977) (dec_false fact978) (dec_true fact979) (dec_false fact980) (dec_true Shared01.fact1207) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_true Shared01.fact1212) (dec_false Shared01.fact1218) (dec_true Shared01.fact1201)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow832 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286144 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, Shared01.fact1223, realises832⟩
-- 00001110100101010000101: sum(discrete-reals, sum(unit-interval-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness833 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact986, fact988, fact990, fact992, fact994, fact996, fact998, fact1000, fact1002, fact1004, fact1006, fact1008, fact1009, fact1011, fact1013, fact1015, fact1016, fact1018, fact1019, fact1020, fact1022, fact1023, fact1025⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises833 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5286256 : Nat).testBit i.val) :=
  Core.mk_realises 5286256 (dec_false fact986) (dec_false fact988) (dec_false fact990) (dec_false fact992) (dec_true fact994) (dec_true fact996) (dec_true fact998) (dec_false fact1000) (dec_true fact1002) (dec_false fact1004) (dec_false fact1006) (dec_true fact1008) (dec_false fact1009) (dec_true fact1011) (dec_false fact1013) (dec_true fact1015) (dec_false fact1016) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_true fact1022) (dec_false fact1023) (dec_true fact1025)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow833 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286256 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1027, realises833⟩
-- 00000000101101010000101: sum(discrete-reals, sum(unit-interval-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness835 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1029, fact1031, fact1033, fact1035, fact1037, fact1039, fact1041, fact1043, fact1045, fact1047, fact1049, fact1051, fact1052, fact1054, fact1056, fact1058, fact1059, fact1061, fact1062, fact1063, fact1065, fact1066, fact1068⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises835 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5287168 : Nat).testBit i.val) :=
  Core.mk_realises 5287168 (dec_false fact1029) (dec_false fact1031) (dec_false fact1033) (dec_false fact1035) (dec_false fact1037) (dec_false fact1039) (dec_false fact1041) (dec_false fact1043) (dec_true fact1045) (dec_false fact1047) (dec_true fact1049) (dec_true fact1051) (dec_false fact1052) (dec_true fact1054) (dec_false fact1056) (dec_true fact1058) (dec_false fact1059) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_true fact1065) (dec_false fact1066) (dec_true fact1068)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow835 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5287168 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1070, realises835⟩
-- 00001110101101010000101: sum(discrete-reals, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness836 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) := ⟨Shared00.fact1053, Shared00.fact1056, Shared00.fact1041, Shared00.fact1058, fact1071, fact1072, fact1073, Shared00.fact1005, Shared01.fact1214, Shared00.fact1006, Shared00.fact1017, Shared00.fact1032, Shared00.fact1026, Shared00.fact1042, Shared00.fact1027, Shared01.fact1205, Shared00.fact1044, Shared00.fact1060, Shared00.fact1035, Shared00.fact1034, Shared01.fact1210, Shared01.fact1217, Shared01.fact1199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises836 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (5287280 : Nat).testBit i.val) :=
  Core.mk_realises 5287280 (dec_false Shared00.fact1053) (dec_false Shared00.fact1056) (dec_false Shared00.fact1041) (dec_false Shared00.fact1058) (dec_true fact1071) (dec_true fact1072) (dec_true fact1073) (dec_false Shared00.fact1005) (dec_true Shared01.fact1214) (dec_false Shared00.fact1006) (dec_true Shared00.fact1017) (dec_true Shared00.fact1032) (dec_false Shared00.fact1026) (dec_true Shared00.fact1042) (dec_false Shared00.fact1027) (dec_true Shared01.fact1205) (dec_false Shared00.fact1044) (dec_false Shared00.fact1060) (dec_false Shared00.fact1035) (dec_false Shared00.fact1034) (dec_true Shared01.fact1210) (dec_false Shared01.fact1217) (dec_true Shared01.fact1199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow836 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5287280 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)), inferInstance, Shared01.fact1221, realises836⟩
-- 00001110100111010000101: sum(either-or, sum(unit-interval-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness845 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises845 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5290352 : Nat).testBit i.val) :=
  Core.mk_realises 5290352 (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_true fact1078) (dec_true fact1079) (dec_true fact1080) (dec_false fact1081) (dec_true fact1082) (dec_false fact1083) (dec_false fact1084) (dec_true fact1085) (dec_true fact1087) (dec_true fact1088) (dec_false fact1089) (dec_true fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_true fact1095) (dec_false fact1096) (dec_true fact1097)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow845 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1098, realises845⟩
-- 00000000001111010000101: sum(unit-interval-scott, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness846 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises846 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5291008 : Nat).testBit i.val) :=
  Core.mk_realises 5291008 (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_true fact1109) (dec_true fact1110) (dec_true fact1111) (dec_true fact1112) (dec_false fact1113) (dec_true fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_true fact1119) (dec_false fact1120) (dec_true fact1121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow846 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1122, realises846⟩
-- 00001110101111010000101: sum(either-or, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness848 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) := ⟨fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises848 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (5291376 : Nat).testBit i.val) :=
  Core.mk_realises 5291376 (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_true fact1127) (dec_true fact1128) (dec_true fact1129) (dec_false fact1130) (dec_true fact1131) (dec_false fact1132) (dec_true fact1133) (dec_true fact1134) (dec_true fact1135) (dec_true fact1136) (dec_false fact1137) (dec_true fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_true fact1143) (dec_false fact1144) (dec_true fact1145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow848 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291376 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)), inferInstance, fact1146, realises848⟩
-- 00000000100101000000111: sum(sum(khalimsky-line, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness910 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1147, fact1148, fact1149, fact1150, Shared02.fact1221, Shared02.fact1243, Shared02.fact1237, fact1151, Shared02.fact1231, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, Shared02.fact1219, fact1158, fact1159, fact1160, fact1162, Shared02.fact1226, Shared02.fact1235, Shared02.fact1216⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises910 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7350528 : Nat).testBit i.val) :=
  Core.mk_realises 7350528 (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false Shared02.fact1221) (dec_false Shared02.fact1243) (dec_false Shared02.fact1237) (dec_false fact1151) (dec_true Shared02.fact1231) (dec_false fact1152) (dec_false fact1153) (dec_true fact1154) (dec_false fact1155) (dec_true fact1156) (dec_false fact1157) (dec_false Shared02.fact1219) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1162) (dec_true Shared02.fact1226) (dec_true Shared02.fact1235) (dec_true Shared02.fact1216)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow910 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350528 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, Shared02.fact1241, realises910⟩
-- 00001110100101000000111: sum(khalimsky-line, sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness911 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1183, fact1184, fact1186, fact1187⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises911 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7350640 : Nat).testBit i.val) :=
  Core.mk_realises 7350640 (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_true fact1167) (dec_true fact1168) (dec_true fact1169) (dec_false fact1170) (dec_true fact1171) (dec_false fact1172) (dec_false fact1173) (dec_true fact1174) (dec_false fact1175) (dec_true fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1183) (dec_true fact1184) (dec_true fact1186) (dec_true fact1187)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow911 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1188, realises911⟩
-- 00000000101101000000111: sum(khalimsky-line, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness913 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises913 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7351552 : Nat).testBit i.val) :=
  Core.mk_realises 7351552 (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_true fact1197) (dec_false fact1198) (dec_true fact1199) (dec_true fact1200) (dec_false fact1201) (dec_true fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_true fact1209) (dec_true fact1210) (dec_true fact1211)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow913 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7351552 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1212, realises913⟩
-- 00001110101101000000111: sum(khalimsky-line, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness914 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises914 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (7351664 : Nat).testBit i.val) :=
  Core.mk_realises 7351664 (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_true fact1217) (dec_true fact1218) (dec_true fact1219) (dec_false fact1220) (dec_true fact1221) (dec_false fact1222) (dec_true fact1223) (dec_true fact1224) (dec_false fact1225) (dec_true fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_true fact1233) (dec_true fact1234) (dec_true fact1235)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow914 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7351664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1236, realises914⟩
-- 00000000100111000000111: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness922 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1237, fact1238, fact1239, fact1240, Shared00.fact1281, Shared00.fact1290, Shared00.fact1288, fact1241, Shared00.fact1283, fact1242, fact1243, fact1244, Shared00.fact1280, fact1245, fact1246, Shared00.fact1275, fact1248, fact1249, fact1251, fact1252, Shared00.fact1282, Shared00.fact1287, Shared00.fact1274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises922 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7354624 : Nat).testBit i.val) :=
  Core.mk_realises 7354624 (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false Shared00.fact1281) (dec_false Shared00.fact1290) (dec_false Shared00.fact1288) (dec_false fact1241) (dec_true Shared00.fact1283) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_true Shared00.fact1280) (dec_true fact1245) (dec_false fact1246) (dec_false Shared00.fact1275) (dec_false fact1248) (dec_false fact1249) (dec_false fact1251) (dec_false fact1252) (dec_true Shared00.fact1282) (dec_true Shared00.fact1287) (dec_true Shared00.fact1274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow922 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, Shared00.fact1289, realises922⟩
-- 00001110100111000000111: sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness923 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact798, fact800, fact802, fact804, fact806, fact808, fact810, fact812, fact814, fact816, fact818, fact820, fact909, fact823, fact825, fact827, fact1253, fact830, fact1254, fact1182, fact834, fact1185, fact837⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises923 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (7354736 : Nat).testBit i.val) :=
  Core.mk_realises 7354736 (dec_false fact798) (dec_false fact800) (dec_false fact802) (dec_false fact804) (dec_true fact806) (dec_true fact808) (dec_true fact810) (dec_false fact812) (dec_true fact814) (dec_false fact816) (dec_false fact818) (dec_true fact820) (dec_true fact909) (dec_true fact823) (dec_false fact825) (dec_false fact827) (dec_false fact1253) (dec_false fact830) (dec_false fact1254) (dec_false fact1182) (dec_true fact834) (dec_true fact1185) (dec_true fact837)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow923 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact839, realises923⟩
-- 00000000101111000000111: sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness925 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact841, fact843, fact845, fact847, Shared02.fact1220, Shared02.fact1242, Shared02.fact1236, fact852, Shared02.fact1230, fact855, fact857, fact787, Shared01.fact1053, fact790, fact792, Shared02.fact1218, fact1247, fact865, fact1250, fact1161, Shared02.fact1225, Shared02.fact1234, Shared02.fact1215⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises925 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (7355648 : Nat).testBit i.val) :=
  Core.mk_realises 7355648 (dec_false fact841) (dec_false fact843) (dec_false fact845) (dec_false fact847) (dec_false Shared02.fact1220) (dec_false Shared02.fact1242) (dec_false Shared02.fact1236) (dec_false fact852) (dec_true Shared02.fact1230) (dec_false fact855) (dec_true fact857) (dec_true fact787) (dec_true Shared01.fact1053) (dec_true fact790) (dec_false fact792) (dec_false Shared02.fact1218) (dec_false fact1247) (dec_false fact865) (dec_false fact1250) (dec_false fact1161) (dec_true Shared02.fact1225) (dec_true Shared02.fact1234) (dec_true Shared02.fact1215)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow925 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7355648 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, Shared02.fact1240, realises925⟩
-- 00001110101111000000111: product(poset-two-zeros, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness926 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) := ⟨Shared03.fact1132, fact415, fact418, fact421, Shared03.fact1122, fact430, fact429, Shared03.fact1081, Shared03.fact1123, Shared03.fact1085, Shared03.fact1121, Shared03.fact1103, Shared03.fact1095, Shared03.fact1116, Shared03.fact1097, Shared03.fact1090, Shared03.fact1118, fact445, fact483, fact475, Shared03.fact1112, Shared02.fact1233, Shared03.fact1088⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises926 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (7355760 : Nat).testBit i.val) :=
  Core.mk_realises 7355760 (dec_false Shared03.fact1132) (dec_false fact415) (dec_false fact418) (dec_false fact421) (dec_true Shared03.fact1122) (dec_true fact430) (dec_true fact429) (dec_false Shared03.fact1081) (dec_true Shared03.fact1123) (dec_false Shared03.fact1085) (dec_true Shared03.fact1121) (dec_true Shared03.fact1103) (dec_true Shared03.fact1095) (dec_true Shared03.fact1116) (dec_false Shared03.fact1097) (dec_false Shared03.fact1090) (dec_false Shared03.fact1118) (dec_false fact445) (dec_false fact483) (dec_false fact475) (dec_true Shared03.fact1112) (dec_true Shared02.fact1233) (dec_true Shared03.fact1088)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow926 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7355760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)), inferInstance, Shared03.fact1134, realises926⟩
-- 00000000100101010000111: sum(sum(khalimsky-line, unit-interval-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness973 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1256, fact1258, fact1260, fact1262, Shared03.fact1214, Shared03.fact1227, Shared03.fact1223, fact1264, Shared03.fact1219, fact1266, fact1267, fact1269, fact1271, fact1273, fact1275, Shared03.fact1212, fact1277, fact1279, fact1281, fact1283, Shared03.fact1216, Shared03.fact1221, Shared03.fact1208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises973 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7383296 : Nat).testBit i.val) :=
  Core.mk_realises 7383296 (dec_false fact1256) (dec_false fact1258) (dec_false fact1260) (dec_false fact1262) (dec_false Shared03.fact1214) (dec_false Shared03.fact1227) (dec_false Shared03.fact1223) (dec_false fact1264) (dec_true Shared03.fact1219) (dec_false fact1266) (dec_false fact1267) (dec_true fact1269) (dec_false fact1271) (dec_true fact1273) (dec_false fact1275) (dec_true Shared03.fact1212) (dec_false fact1277) (dec_false fact1279) (dec_false fact1281) (dec_false fact1283) (dec_true Shared03.fact1216) (dec_true Shared03.fact1221) (dec_true Shared03.fact1208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow973 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383296 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, Shared03.fact1225, realises973⟩
-- 00001110100101010000111: sum(khalimsky-line, sum(unit-interval-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness974 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1304, fact1305, fact1307, fact1308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises974 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (7383408 : Nat).testBit i.val) :=
  Core.mk_realises 7383408 (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_true fact1288) (dec_true fact1289) (dec_true fact1290) (dec_false fact1291) (dec_true fact1292) (dec_false fact1293) (dec_false fact1294) (dec_true fact1295) (dec_false fact1296) (dec_true fact1297) (dec_false fact1298) (dec_true fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1304) (dec_true fact1305) (dec_true fact1307) (dec_true fact1308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow974 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1309, realises974⟩
-- 00000000101101010000111: sum(khalimsky-line, sum(unit-interval-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness976 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1330, fact1331, fact1333, fact1334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises976 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7384320 : Nat).testBit i.val) :=
  Core.mk_realises 7384320 (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_true fact1318) (dec_false fact1319) (dec_true fact1320) (dec_true fact1321) (dec_false fact1322) (dec_true fact1323) (dec_false fact1324) (dec_true fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1330) (dec_true fact1331) (dec_true fact1333) (dec_true fact1334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow976 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7384320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1335, realises976⟩
-- 00001110101101010000111: sum(khalimsky-line, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness977 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) := ⟨fact1255, fact1257, fact1259, fact1261, fact1336, fact1337, fact1338, fact1263, Shared03.fact947, fact1265, fact1339, fact1268, fact1270, fact1272, fact1274, Shared03.fact942, fact1276, fact1278, fact1280, fact1282, Shared03.fact945, Shared03.fact948, Shared03.fact940⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises977 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (7384432 : Nat).testBit i.val) :=
  Core.mk_realises 7384432 (dec_false fact1255) (dec_false fact1257) (dec_false fact1259) (dec_false fact1261) (dec_true fact1336) (dec_true fact1337) (dec_true fact1338) (dec_false fact1263) (dec_true Shared03.fact947) (dec_false fact1265) (dec_true fact1339) (dec_true fact1268) (dec_false fact1270) (dec_true fact1272) (dec_false fact1274) (dec_true Shared03.fact942) (dec_false fact1276) (dec_false fact1278) (dec_false fact1280) (dec_false fact1282) (dec_true Shared03.fact945) (dec_true Shared03.fact948) (dec_true Shared03.fact940)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow977 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7384432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)), inferInstance, Shared03.fact950, realises977⟩
-- 00000000100111010000111: sum(unit-interval-scott, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness985 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1340, fact1341, fact1342, fact1343, Shared02.fact1275, Shared02.fact1282, Shared02.fact1280, fact1344, Shared02.fact1278, fact1345, fact1346, fact1347, Shared02.fact1274, fact1348, fact1349, Shared02.fact1272, fact1350, fact1351, fact1352, fact1353, Shared02.fact1276, Shared02.fact1279, Shared02.fact1270⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises985 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7387392 : Nat).testBit i.val) :=
  Core.mk_realises 7387392 (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false Shared02.fact1275) (dec_false Shared02.fact1282) (dec_false Shared02.fact1280) (dec_false fact1344) (dec_true Shared02.fact1278) (dec_false fact1345) (dec_false fact1346) (dec_true fact1347) (dec_true Shared02.fact1274) (dec_true fact1348) (dec_false fact1349) (dec_true Shared02.fact1272) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_true Shared02.fact1276) (dec_true Shared02.fact1279) (dec_true Shared02.fact1270)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow985 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, Shared02.fact1281, realises985⟩
-- 00001110100111010000111: sum(unit-interval-scott, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness986 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact985, fact987, fact989, fact991, fact993, fact995, fact997, fact999, fact1001, fact1003, fact1005, fact1007, fact1086, fact1010, fact1012, fact1014, fact1354, fact1017, fact1355, fact1303, fact1021, fact1306, fact1024⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises986 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7387504 : Nat).testBit i.val) :=
  Core.mk_realises 7387504 (dec_false fact985) (dec_false fact987) (dec_false fact989) (dec_false fact991) (dec_true fact993) (dec_true fact995) (dec_true fact997) (dec_false fact999) (dec_true fact1001) (dec_false fact1003) (dec_false fact1005) (dec_true fact1007) (dec_true fact1086) (dec_true fact1010) (dec_false fact1012) (dec_true fact1014) (dec_false fact1354) (dec_false fact1017) (dec_false fact1355) (dec_false fact1303) (dec_true fact1021) (dec_true fact1306) (dec_true fact1024)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow986 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1026, realises986⟩
-- 00000000101111010000111: sum(unit-interval-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness988 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1028, fact1030, fact1032, fact1034, fact1036, fact1038, fact1040, fact1042, fact1044, fact1046, fact1048, fact1050, fact1356, fact1053, fact1055, fact1057, fact1357, fact1060, fact1358, fact1329, fact1064, fact1332, fact1067⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises988 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7388416 : Nat).testBit i.val) :=
  Core.mk_realises 7388416 (dec_false fact1028) (dec_false fact1030) (dec_false fact1032) (dec_false fact1034) (dec_false fact1036) (dec_false fact1038) (dec_false fact1040) (dec_false fact1042) (dec_true fact1044) (dec_false fact1046) (dec_true fact1048) (dec_true fact1050) (dec_true fact1356) (dec_true fact1053) (dec_false fact1055) (dec_true fact1057) (dec_false fact1357) (dec_false fact1060) (dec_false fact1358) (dec_false fact1329) (dec_true fact1064) (dec_true fact1332) (dec_true fact1067)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow988 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7388416 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1069, realises988⟩
-- 00001110101111010000111: unit-interval-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness989 : (¬(TopologyByExample.TDSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(T1Space TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(T2Space TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.UnitIntervalScottSpace) ∧ (CompactSpace TopologyByExample.UnitIntervalScottSpace) ∧ (LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(PrespectralSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(Finite TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(Countable TopologyByExample.UnitIntervalScottSpace)) ∧ (FirstCountableTopology TopologyByExample.UnitIntervalScottSpace) ∧ (SecondCountableTopology TopologyByExample.UnitIntervalScottSpace) ∧ (BaireSpace TopologyByExample.UnitIntervalScottSpace) := ⟨Shared03.fact1131, Shared00.fact1038, Shared00.fact1040, Shared00.fact1057, Shared03.fact936, Shared03.fact938, Shared03.fact937, Shared03.fact1078, Shared03.fact946, Shared03.fact1084, Shared03.fact934, Shared03.fact1102, Shared03.fact1094, Shared03.fact935, Shared03.fact1083, Shared03.fact941, Shared00.fact1308, Shared00.fact1059, fact1359, Shared03.fact1077, Shared03.fact944, Shared03.fact943, Shared03.fact939⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises989 : Core.studyRow (TopologyByExample.UnitIntervalScottSpace) = (fun i ↦ (7388528 : Nat).testBit i.val) :=
  Core.mk_realises 7388528 (dec_false Shared03.fact1131) (dec_false Shared00.fact1038) (dec_false Shared00.fact1040) (dec_false Shared00.fact1057) (dec_true Shared03.fact936) (dec_true Shared03.fact938) (dec_true Shared03.fact937) (dec_false Shared03.fact1078) (dec_true Shared03.fact946) (dec_false Shared03.fact1084) (dec_true Shared03.fact934) (dec_true Shared03.fact1102) (dec_true Shared03.fact1094) (dec_true Shared03.fact935) (dec_false Shared03.fact1083) (dec_true Shared03.fact941) (dec_false Shared00.fact1308) (dec_false Shared00.fact1059) (dec_false fact1359) (dec_false Shared03.fact1077) (dec_true Shared03.fact944) (dec_true Shared03.fact943) (dec_true Shared03.fact939)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow989 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7388528 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UnitIntervalScottSpace), inferInstance, Shared03.fact949, realises989⟩
-- 10001000000000000001111: closed-extension(sum(cofinite-naturals, product(two-limit-sequence, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1018 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) := ⟨fact1360, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1018 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) = (fun i ↦ (7864337 : Nat).testBit i.val) :=
  Core.mk_realises 7864337 (dec_true fact1360) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_true fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_true fact1381) (dec_true fact1382) (dec_true fact1383) (dec_true fact1384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1018 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864337 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))), inferInstance, fact1385, realises1018⟩
-- 00000000000111100001111: closed-extension(sum(nat-top-scott, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1043 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1386, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1043 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7895040 : Nat).testBit i.val) :=
  Core.mk_realises 7895040 (dec_false fact1386) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_true fact1399) (dec_true fact1400) (dec_true fact1401) (dec_true fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_true fact1407) (dec_true fact1408) (dec_true fact1409) (dec_true fact1410)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1043 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895040 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1411, realises1043⟩
-- 10000000000111100001111: closed-extension(product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1044 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1412, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1044 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7895041 : Nat).testBit i.val) :=
  Core.mk_realises 7895041 (dec_true fact1412) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_true fact1424) (dec_true fact1425) (dec_true fact1426) (dec_true fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_true fact1432) (dec_true fact1433) (dec_true fact1434) (dec_true fact1435)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1044 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895041 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1436, realises1044⟩
-- 00001110000111100001111: product(two-limit-sequence, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1047 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared00.fact946, fact1437, fact1438, fact1439, Shared00.fact937, Shared00.fact948, Shared00.fact945, Shared00.fact923, Shared00.fact942, Shared00.fact929, Shared00.fact932, Shared00.fact935, fact1440, Shared00.fact940, Shared00.fact934, Shared00.fact933, fact1441, fact1442, fact1443, Shared00.fact936, Shared00.fact939, Shared00.fact943, Shared00.fact931⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1047 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7895152 : Nat).testBit i.val) :=
  Core.mk_realises 7895152 (dec_false Shared00.fact946) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true Shared00.fact937) (dec_true Shared00.fact948) (dec_true Shared00.fact945) (dec_false Shared00.fact923) (dec_false Shared00.fact942) (dec_false Shared00.fact929) (dec_false Shared00.fact932) (dec_true Shared00.fact935) (dec_true fact1440) (dec_true Shared00.fact940) (dec_true Shared00.fact934) (dec_false Shared00.fact933) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_true Shared00.fact936) (dec_true Shared00.fact939) (dec_true Shared00.fact943) (dec_true Shared00.fact931)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1047 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared00.fact947, realises1047⟩
-- 00001100100000000000001: uncountable-johnstone-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1118 : (¬(TopologyByExample.TDSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(T1Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(T2Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (TopologyByExample.DSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(AlexandrovDiscrete TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) ∧ (¬(TopologyByExample.BSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(CompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(LocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(PrespectralSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(Finite TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(Countable TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(SecondCountableTopology TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (BaireSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) := ⟨fact1450, fact1451, fact1453, fact1454, fact1455, fact1446, fact1447, fact1449, fact1444, fact1458, fact1457, fact1459, fact1460, fact1456, fact1461, fact1452, fact1462, fact1464, fact1465, fact1466, fact1448, fact1467, fact1468⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1118 : Core.studyRow (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) = (fun i ↦ (4194608 : Nat).testBit i.val) :=
  Core.mk_realises 4194608 (dec_false fact1450) (dec_false fact1451) (dec_false fact1453) (dec_false fact1454) (dec_true fact1455) (dec_true fact1446) (dec_false fact1447) (dec_false fact1449) (dec_true fact1444) (dec_false fact1458) (dec_false fact1457) (dec_false fact1459) (dec_false fact1460) (dec_false fact1456) (dec_false fact1461) (dec_false fact1452) (dec_false fact1462) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1448) (dec_false fact1467) (dec_true fact1468)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo), inferInstance, fact1445, realises1118⟩
-- 00001100100010000000001: closed-extension(open-extension(uncountable-johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1119 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) := ⟨fact1470, fact1471, fact1474, fact1479, fact1481, fact1483, fact1485, fact1487, fact1489, fact1491, fact1493, fact1495, fact1497, fact1499, fact1501, fact1473, fact1503, fact1511, fact1513, fact1515, fact1509, fact1517, fact1518⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1119 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) = (fun i ↦ (4198704 : Nat).testBit i.val) :=
  Core.mk_realises 4198704 (dec_false fact1470) (dec_false fact1471) (dec_false fact1474) (dec_false fact1479) (dec_true fact1481) (dec_true fact1483) (dec_false fact1485) (dec_false fact1487) (dec_true fact1489) (dec_false fact1491) (dec_false fact1493) (dec_false fact1495) (dec_true fact1497) (dec_false fact1499) (dec_false fact1501) (dec_false fact1473) (dec_false fact1503) (dec_false fact1511) (dec_false fact1513) (dec_false fact1515) (dec_false fact1509) (dec_false fact1517) (dec_true fact1518)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198704 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))), inferInstance, fact1520, realises1119⟩
-- 00001100100000000000000: sum(smyth-powerdomain-rationals, uncountable-johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1137 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(T1Space ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(T2Space ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(CompactSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(Finite ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(Countable ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(BaireSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) := ⟨fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1137 : Core.studyRow ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) = (fun i ↦ (304 : Nat).testBit i.val) :=
  Core.mk_realises 304 (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_true fact1525) (dec_true fact1526) (dec_false fact1527) (dec_false fact1528) (dec_true fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (304 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)), inferInstance, fact1544, realises1137⟩
-- 00001100100010000000000: sum(closed-extension(open-extension(uncountable-johnstone-dcpo)), open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1169 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1169 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (4400 : Nat).testBit i.val) :=
  Core.mk_realises 4400 (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_true fact1549) (dec_true fact1550) (dec_false fact1551) (dec_false fact1552) (dec_true fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_true fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4400 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1568, realises1169⟩
-- 00001110100000000000001: sum(sum(discrete-reals, sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott))), closed-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1171 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1171 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (4194672 : Nat).testBit i.val) :=
  Core.mk_realises 4194672 (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_true fact1573) (dec_true fact1574) (dec_true fact1575) (dec_false fact1576) (dec_true fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_true fact1591)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194672 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1592, realises1171⟩
-- 00001110100010000000000: sum(open-extension(smyth-powerdomain-rationals), sum(poset-two-zeros, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1177 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1177 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4464 : Nat).testBit i.val) :=
  Core.mk_realises 4464 (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_true fact1597) (dec_true fact1598) (dec_true fact1599) (dec_false fact1600) (dec_true fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_true fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4464 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact1616, realises1177⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
