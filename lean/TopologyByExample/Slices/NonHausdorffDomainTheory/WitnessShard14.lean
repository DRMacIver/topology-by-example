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
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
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
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Spaces.WheelAdditionalProperties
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
Generated witness proof shard 14 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private noncomputable abbrev sp1 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private noncomputable abbrev sp2 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp3 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp4 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))
private noncomputable abbrev sp5 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp6 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp11 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp12 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp13 := (TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp14 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp15 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp16 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp18 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp20 := (Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp21 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp22 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp23 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp25 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp26 := (TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp31 := (Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp33 := (Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp34 := (Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp35 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp36 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp37 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp38 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp39 := (ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp40 := (Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp41 := (Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp42 := (Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp43 := (Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp44 := (TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp45 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp46 := (Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp47 := (TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp48 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp49 := (Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp50 := (Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp51 := (Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp52 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp53 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp54 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp55 := (TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp56 := TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp57 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp58 := (Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp59 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp61 := (Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp62 := (Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp63 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp64 := (Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp65 := (Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp66 := (Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp67 := (Circle × Circle) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp68 := (Circle × Circle) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : TopologyByExample.TDSpace (sp26) :=
  propLogic67 _ _ _ Shared02.fact963 Shared03.fact425 («conditional_rule.sum-t-d» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact1 : ¬(T1Space (sp26)) :=
  propLogic69 _ _ _ Shared03.fact428 («conditional_rule.sum-t1» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic69 _ _ _ Shared03.fact413 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact3 : ¬(T2Space (sp26)) :=
  propLogic69 _ _ _ Shared03.fact430 («conditional_rule.sum-t2» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic69 _ _ _ Shared03.fact408 («conditional_rule.sum-d-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic69 _ _ _ Shared03.fact431 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic69 _ _ _ Shared03.fact423 («conditional_rule.sum-sober» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic69 _ _ _ Shared03.fact387 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic69 _ _ _ Shared03.fact416 («conditional_rule.sum-scott» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic69 _ _ _ Shared03.fact388 («conditional_rule.sum-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic69 _ _ _ Shared03.fact391 («conditional_rule.sum-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact11 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic67 _ _ _ Shared02.fact977 Shared03.fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact12 : ¬(CompactSpace (sp26)) :=
  propLogic66 _ _ _ Shared02.fact970 («conditional_rule.sum-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact13 : LocallyCompactSpace (sp26) :=
  propLogic67 _ _ _ Shared02.fact975 Shared03.fact414 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact14 : PrespectralSpace (sp26) :=
  propLogic67 _ _ _ Shared02.fact976 Shared03.fact399 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic69 _ _ _ Shared03.fact392 («conditional_rule.sum-coherent» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic69 _ _ _ Shared03.fact415 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic69 _ _ _ Shared03.fact432 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact18 : ¬(Finite (sp26)) :=
  propLogic69 _ _ _ Shared03.fact409 («conditional_rule.sum-finite» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact19 : ¬(Countable (sp26)) :=
  propLogic69 _ _ _ Shared03.fact406 («conditional_rule.sum-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp26)) :=
  propLogic66 _ _ _ Shared02.fact958 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp26)) :=
  propLogic66 _ _ _ Shared02.fact983 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact22 : ¬(BaireSpace (sp26)) :=
  propLogic69 _ _ _ Shared03.fact390 («conditional_rule.sum-baire» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact23 : T0Space (sp26) :=
  propLogic67 _ _ _ Shared02.fact985 Shared03.fact426 («conditional_rule.sum-t0» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact24 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic61 _ _ _ Shared02.fact591 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact25 : ¬(T1Space (sp41)) :=
  propLogic61 _ _ _ Shared02.fact593 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic61 _ _ _ Shared02.fact585 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact27 : ¬(T2Space (sp41)) :=
  propLogic61 _ _ _ Shared02.fact594 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact28 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic61 _ _ _ Shared02.fact582 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic61 _ _ _ Shared02.fact595 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic61 _ _ _ Shared02.fact590 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic61 _ _ _ Shared02.fact572 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic61 _ _ _ Shared02.fact588 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic61 _ _ _ Shared02.fact573 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic61 _ _ _ Shared02.fact575 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact35 : TopologyByExample.CoreCompactSpace (Circle × Circle) :=
  propLogic45 _ _ Shared03.fact18 Shared03.fact18 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact36 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic65 _ _ _ fact35 Shared02.fact580 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact37 : CompactSpace (sp41) :=
  propLogic65 _ _ _ Shared02.fact1001 Shared02.fact578 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact38 : LocallyCompactSpace (Circle × Circle) :=
  propLogic45 _ _ Shared03.fact17 Shared03.fact17 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact39 : LocallyCompactSpace (sp41) :=
  propLogic65 _ _ _ fact38 Shared02.fact586 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition40 : Nonempty Circle := by
  have h83 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h83
private theorem fact41 : ¬(PrespectralSpace (Circle × Circle)) :=
  have _h84 : Nonempty Circle := condition40
  have _h85 : Nonempty Circle := condition40
  propLogic43 _ _ Shared03.fact9 («conditional_rule.product-compact-open-basis» (X := (Circle)) (Y := (Circle)))
private theorem fact42 : ¬(PrespectralSpace (sp41)) :=
  propLogic58 _ _ _ fact41 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact43 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic65 _ _ _ Shared02.fact1000 Shared02.fact577 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact44 : ¬(TopologicalSpace.NoetherianSpace (Circle × Circle)) :=
  have _h92 : Nonempty Circle := condition40
  have _h93 : Nonempty Circle := condition40
  propLogic43 _ _ Shared03.fact26 («conditional_rule.product-noetherian» (X := (Circle)) (Y := (Circle)))
private theorem fact45 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic58 _ _ _ fact44 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact46 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic61 _ _ _ Shared02.fact596 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact47 : ¬(Finite (sp41)) :=
  propLogic61 _ _ _ Shared02.fact583 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact48 : ¬(Countable (sp41)) :=
  propLogic61 _ _ _ Shared02.fact581 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact49 : ¬(FirstCountableTopology (sp41)) :=
  propLogic61 _ _ _ Shared02.fact584 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact50 : ¬(SecondCountableTopology (sp41)) :=
  propLogic61 _ _ _ Shared02.fact589 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact51 : ¬(BaireSpace (sp41)) :=
  propLogic61 _ _ _ Shared02.fact574 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact52 : T0Space (sp41) :=
  propLogic65 _ _ _ Shared02.fact1016 Shared02.fact592 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact53 : TopologyByExample.TDSpace (sp50) :=
  propLogic65 _ _ _ Shared02.fact1013 Shared01.fact555 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact54 : ¬(T1Space (sp50)) :=
  propLogic61 _ _ _ Shared01.fact558 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact55 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic61 _ _ _ Shared01.fact550 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact56 : ¬(T2Space (sp50)) :=
  propLogic61 _ _ _ Shared01.fact560 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact57 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic61 _ _ _ Shared01.fact546 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact58 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic61 _ _ _ Shared01.fact561 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact59 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic61 _ _ _ Shared01.fact554 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact60 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic61 _ _ _ Shared01.fact534 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact61 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic61 _ _ _ Shared01.fact552 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact62 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic61 _ _ _ Shared01.fact535 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact63 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic61 _ _ _ Shared01.fact537 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact64 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic65 _ _ _ fact35 Shared01.fact543 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact65 : CompactSpace (sp50) :=
  propLogic65 _ _ _ Shared02.fact1001 Shared01.fact541 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact66 : LocallyCompactSpace (sp50) :=
  propLogic65 _ _ _ fact38 Shared01.fact551 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact67 : ¬(PrespectralSpace (sp50)) :=
  propLogic58 _ _ _ fact41 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact68 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic65 _ _ _ Shared02.fact1000 Shared01.fact539 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact69 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic58 _ _ _ fact44 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact70 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic61 _ _ _ Shared01.fact564 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact71 : ¬(Finite (sp50)) :=
  propLogic61 _ _ _ Shared01.fact547 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact72 : ¬(Countable (sp50)) :=
  propLogic61 _ _ _ Shared01.fact544 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact73 : ¬(FirstCountableTopology (sp50)) :=
  propLogic61 _ _ _ Shared01.fact548 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact74 : ¬(SecondCountableTopology (sp50)) :=
  propLogic61 _ _ _ Shared01.fact553 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact75 : ¬(BaireSpace (sp50)) :=
  propLogic61 _ _ _ Shared01.fact536 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact76 : T0Space (sp50) :=
  propLogic65 _ _ _ Shared02.fact1016 Shared01.fact556 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact77 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic61 _ _ _ Shared02.fact505 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact78 : ¬(T1Space (sp49)) :=
  propLogic61 _ _ _ Shared02.fact508 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact79 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic61 _ _ _ Shared02.fact499 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact80 : ¬(T2Space (sp49)) :=
  propLogic61 _ _ _ Shared02.fact510 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact81 : TopologyByExample.DSpace (sp49) :=
  propLogic65 _ _ _ Shared02.fact1009 Shared02.fact492 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact82 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic61 _ _ _ Shared02.fact511 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact83 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic61 _ _ _ Shared02.fact504 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact84 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic61 _ _ _ Shared02.fact480 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact85 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic61 _ _ _ Shared02.fact501 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact86 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic61 _ _ _ Shared02.fact481 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact87 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic61 _ _ _ Shared02.fact483 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact88 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic65 _ _ _ fact35 Shared02.fact488 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact89 : CompactSpace (sp49) :=
  propLogic65 _ _ _ Shared02.fact1001 Shared02.fact486 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact90 : LocallyCompactSpace (sp49) :=
  propLogic65 _ _ _ fact38 Shared02.fact500 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact91 : ¬(PrespectralSpace (sp49)) :=
  propLogic58 _ _ _ fact41 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact92 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic65 _ _ _ Shared02.fact1000 Shared02.fact485 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact93 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic58 _ _ _ fact44 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact94 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic61 _ _ _ Shared02.fact514 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact95 : ¬(Finite (sp49)) :=
  propLogic61 _ _ _ Shared02.fact496 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact96 : ¬(Countable (sp49)) :=
  propLogic61 _ _ _ Shared02.fact490 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact97 : ¬(FirstCountableTopology (sp49)) :=
  propLogic61 _ _ _ Shared02.fact497 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact98 : ¬(SecondCountableTopology (sp49)) :=
  propLogic61 _ _ _ Shared02.fact503 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact99 : ¬(BaireSpace (sp49)) :=
  propLogic61 _ _ _ Shared02.fact482 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact100 : T0Space (sp49) :=
  propLogic65 _ _ _ Shared02.fact1016 Shared02.fact506 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact101 : TopologyByExample.TDSpace (sp61) :=
  propLogic42 _ _ _ Shared02.fact1013 Shared02.fact620 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact102 : T1Space (sp61) :=
  propLogic42 _ _ _ Shared02.fact1017 Shared02.fact607 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact103 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic40 _ _ _ Shared02.fact613 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact104 : ¬(T2Space (sp61)) :=
  propLogic40 _ _ _ Shared02.fact629 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact105 : TopologyByExample.DSpace (sp61) :=
  propLogic42 _ _ _ Shared02.fact1009 Shared02.fact608 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact106 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic40 _ _ _ Shared02.fact612 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact107 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic40 _ _ _ Shared02.fact618 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact108 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic40 _ _ _ Shared02.fact650 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact109 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic40 _ _ _ Shared02.fact677 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact110 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic40 _ _ _ Shared02.fact654 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact111 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic40 _ _ _ Shared02.fact653 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact112 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic42 _ _ _ fact35 Shared02.fact605 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact113 : CompactSpace (sp61) :=
  propLogic42 _ _ _ Shared02.fact1001 Shared02.fact626 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact114 : LocallyCompactSpace (sp61) :=
  propLogic42 _ _ _ fact38 Shared02.fact604 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact115 : ¬(PrespectralSpace (sp61)) :=
  propLogic41 _ _ _ fact41 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact116 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic42 _ _ _ Shared02.fact1000 Shared00.fact6 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact117 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic41 _ _ _ fact44 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact118 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic40 _ _ _ Shared02.fact633 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact119 : ¬(Finite (sp61)) :=
  propLogic40 _ _ _ Shared00.fact14 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact120 : ¬(Countable (sp61)) :=
  propLogic41 _ _ _ Shared02.fact1006 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact121 : ¬(FirstCountableTopology (sp61)) :=
  propLogic40 _ _ _ Shared02.fact610 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact122 : ¬(SecondCountableTopology (sp61)) :=
  propLogic40 _ _ _ Shared02.fact616 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact123 : ¬(BaireSpace (sp61)) :=
  propLogic40 _ _ _ Shared02.fact597 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact124 : T0Space (sp61) :=
  propLogic42 _ _ _ Shared02.fact1016 Shared02.fact622 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact125 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic58 _ _ _ Shared02.fact127 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact126 : ¬(T1Space (sp23)) :=
  propLogic58 _ _ _ Shared02.fact129 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact127 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic58 _ _ _ Shared02.fact123 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact128 : ¬(T2Space (sp23)) :=
  propLogic58 _ _ _ Shared02.fact130 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact129 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic61 _ _ _ Shared01.fact696 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact130 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic58 _ _ _ Shared02.fact122 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact131 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic58 _ _ _ Shared02.fact126 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact132 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic58 _ _ _ Shared02.fact109 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact133 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic61 _ _ _ Shared01.fact704 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact134 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic58 _ _ _ Shared02.fact113 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact135 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic58 _ _ _ Shared02.fact112 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact136 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic58 _ _ _ Shared02.fact117 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact137 : ¬(CompactSpace (sp23)) :=
  propLogic58 _ _ _ Shared02.fact116 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact138 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic58 _ _ _ Shared02.fact118 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact139 : ¬(PrespectralSpace (sp23)) :=
  propLogic58 _ _ _ Shared02.fact119 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact140 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic61 _ _ _ Shared01.fact688 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact141 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic58 _ _ _ Shared02.fact124 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact142 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic58 _ _ _ Shared02.fact132 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact143 : ¬(Finite (sp23)) :=
  propLogic58 _ _ _ Shared02.fact121 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact144 : Countable (sp23) :=
  propLogic65 _ _ _ Shared02.fact110 Shared01.fact695 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact145 : ¬(FirstCountableTopology (sp23)) :=
  propLogic58 _ _ _ Shared02.fact108 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact146 : ¬(SecondCountableTopology (sp23)) :=
  propLogic58 _ _ _ Shared02.fact111 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact147 : ¬(BaireSpace (sp23)) :=
  propLogic58 _ _ _ Shared02.fact114 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact148 : T0Space (sp23) :=
  propLogic65 _ _ _ Shared02.fact128 Shared01.fact708 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition149 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h303 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition150 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h305 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h305
private theorem fact151 : ¬(TopologyByExample.TDSpace (sp55)) :=
  have _h304 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h306 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  propLogic61 _ _ _ Shared02.fact127 («conditional_rule.product-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact152 : ¬(T1Space (sp55)) :=
  have _h309 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h310 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  propLogic61 _ _ _ Shared02.fact129 («conditional_rule.product-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact153 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h313 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h314 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  propLogic60 _ _ _ Shared02.fact123 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact154 : ¬(T2Space (sp55)) :=
  have _h317 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h318 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  propLogic61 _ _ _ Shared02.fact130 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact155 : TopologyByExample.DSpace (sp55) :=
  propLogic59 _ _ _ Shared02.fact672 Shared02.fact120 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact156 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  have _h323 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h324 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  propLogic80 _ _ _ _ _ Shared02.fact122 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact157 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  have _h327 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h328 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  propLogic61 _ _ _ Shared02.fact126 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact158 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h331 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h332 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  propLogic61 _ _ _ Shared02.fact109 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact159 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h335 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h336 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  propLogic62 _ _ _ _ _ Shared02.fact722 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact160 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h339 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h340 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  propLogic61 _ _ _ Shared02.fact113 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact161 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h343 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h344 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  propLogic61 _ _ _ Shared02.fact112 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact162 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  have _h347 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h348 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  propLogic61 _ _ _ Shared02.fact117 («conditional_rule.product-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact163 : ¬(CompactSpace (sp55)) :=
  have _h351 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h352 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  propLogic61 _ _ _ Shared02.fact116 («conditional_rule.product-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact164 : ¬(LocallyCompactSpace (sp55)) :=
  have _h355 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h356 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  propLogic60 _ _ _ Shared02.fact118 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact165 : ¬(PrespectralSpace (sp55)) :=
  have _h359 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h360 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  propLogic61 _ _ _ Shared02.fact119 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact166 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h363 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h364 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  propLogic64 _ _ _ _ _ Shared02.fact658 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact167 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h367 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h368 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  propLogic61 _ _ _ Shared02.fact124 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact168 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h371 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h372 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  propLogic61 _ _ _ Shared02.fact132 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact169 : ¬(Finite (sp55)) :=
  have _h375 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h376 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  propLogic61 _ _ _ Shared02.fact121 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact170 : Countable (sp55) :=
  propLogic59 _ _ _ Shared02.fact669 Shared02.fact110 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact171 : ¬(FirstCountableTopology (sp55)) :=
  have _h381 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  propLogic32 _ _ Shared02.fact108 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact172 : ¬(SecondCountableTopology (sp55)) :=
  have _h384 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  propLogic32 _ _ Shared02.fact111 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact173 : ¬(BaireSpace (sp55)) :=
  have _h387 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h388 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  propLogic81 _ _ _ _ _ _ _ Shared02.fact114 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact174 : T0Space (sp55) :=
  propLogic59 _ _ _ Shared02.fact683 Shared02.fact128 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact175 : TopologyByExample.TDSpace (sp39) :=
  propLogic67 _ _ _ Shared01.fact738 Shared02.fact682 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp44)))
private theorem fact176 : T1Space (sp39) :=
  propLogic67 _ _ _ Shared03.fact697 Shared02.fact685 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp44)))
private theorem fact177 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic69 _ _ _ Shared02.fact675 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp44)))
private theorem fact178 : ¬(T2Space (sp39)) :=
  propLogic69 _ _ _ Shared02.fact686 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp44)))
private theorem fact179 : TopologyByExample.DSpace (sp39) :=
  propLogic67 _ _ _ Shared01.fact731 Shared02.fact673 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp44)))
private theorem fact180 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic69 _ _ _ Shared02.fact687 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp44)))
private theorem fact181 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic69 _ _ _ Shared02.fact680 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp44)))
private theorem fact182 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic69 _ _ _ Shared02.fact652 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp44)))
private theorem fact183 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic69 _ _ _ Shared02.fact678 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp44)))
private theorem fact184 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic69 _ _ _ Shared02.fact655 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp44)))
private theorem fact185 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic69 _ _ _ Shared02.fact657 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp44)))
private theorem fact186 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic66 _ _ _ Shared01.fact762 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp44)))
private theorem fact187 : ¬(CompactSpace (sp39)) :=
  propLogic66 _ _ _ Shared01.fact754 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp44)))
private theorem fact188 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic66 _ _ _ Shared03.fact682 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp44)))
private theorem fact189 : ¬(PrespectralSpace (sp39)) :=
  propLogic66 _ _ _ Shared01.fact755 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp44)))
private theorem fact190 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic69 _ _ _ Shared02.fact659 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition191 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h427 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h427
private theorem fact192 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  have _h426 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h428 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition191
  propLogic58 _ _ _ Shared02.fact1020 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact193 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic69 _ _ _ fact192 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp44)))
private theorem fact194 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic69 _ _ _ Shared02.fact688 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp44)))
private theorem fact195 : ¬(Finite (sp44)) :=
  have _h435 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  have _h436 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition191
  propLogic61 _ _ _ Shared00.fact14 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact196 : ¬(Finite (sp39)) :=
  propLogic69 _ _ _ fact195 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp44)))
private theorem fact197 : Countable (sp39) :=
  propLogic67 _ _ _ Shared03.fact677 Shared02.fact670 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp44)))
private theorem fact198 : ¬(FirstCountableTopology (sp39)) :=
  propLogic69 _ _ _ Shared02.fact674 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp44)))
private theorem fact199 : ¬(SecondCountableTopology (sp39)) :=
  propLogic69 _ _ _ Shared02.fact679 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp44)))
private theorem fact200 : ¬(BaireSpace (sp39)) :=
  propLogic69 _ _ _ Shared02.fact656 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp44)))
private theorem fact201 : T0Space (sp39) :=
  propLogic67 _ _ _ Shared03.fact711 Shared02.fact684 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp44)))
private theorem fact202 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic35 _ _ fact125 («conditional_rule.open-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition203 : Nonempty (sp23) := by
  have h453 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h453
  have h452 : Nonempty (sp23) := inferInstance
  exact h452
private theorem fact204 : ¬(T1Space (sp9)) :=
  have _h454 : Nonempty (sp23) := condition203
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp23)))
private theorem fact205 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h457 : Nonempty (sp23) := condition203
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp23)))
private theorem fact206 : ¬(T2Space (sp9)) :=
  have _h460 : Nonempty (sp23) := condition203
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp23)))
private theorem fact207 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic35 _ _ fact129 («conditional_rule.open-extension-d-space» (X := (sp23)))
private theorem fact208 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic35 _ _ fact130 («conditional_rule.open-extension-well-filtered» (X := (sp23)))
private theorem fact209 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic35 _ _ fact131 («conditional_rule.open-extension-sober» (X := (sp23)))
private theorem fact210 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic35 _ _ fact132 («conditional_rule.open-extension-alexandrov» (X := (sp23)))
private theorem fact211 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic35 _ _ fact133 («conditional_rule.open-extension-scott» (X := (sp23)))
private theorem fact212 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic35 _ _ fact134 («conditional_rule.open-extension-b-space» (X := (sp23)))
private theorem fact213 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic35 _ _ fact135 («conditional_rule.open-extension-c-space» (X := (sp23)))
private theorem fact214 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic35 _ _ fact136 («conditional_rule.open-extension-core-compact» (X := (sp23)))
private theorem fact215 : CompactSpace (sp9) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp23)))
private theorem fact216 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic35 _ _ fact138 («conditional_rule.open-extension-locally-compact» (X := (sp23)))
private theorem fact217 : ¬(PrespectralSpace (sp9)) :=
  propLogic35 _ _ fact139 («conditional_rule.open-extension-compact-open-basis» (X := (sp23)))
private theorem fact218 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic35 _ _ fact140 («conditional_rule.open-extension-coherent» (X := (sp23)))
private theorem fact219 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic35 _ _ fact141 («conditional_rule.open-extension-noetherian» (X := (sp23)))
private theorem fact220 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h489 : Nonempty (sp23) := condition203
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact221 : ¬(Finite (sp9)) :=
  propLogic35 _ _ fact143 («conditional_rule.open-extension-finite» (X := (sp23)))
private theorem fact222 : Countable (sp9) :=
  propLogic36 _ _ fact144 («conditional_rule.open-extension-countable» (X := (sp23)))
private theorem fact223 : ¬(FirstCountableTopology (sp9)) :=
  propLogic35 _ _ fact145 («conditional_rule.open-extension-first-countable» (X := (sp23)))
private theorem fact224 : ¬(SecondCountableTopology (sp9)) :=
  propLogic35 _ _ fact146 («conditional_rule.open-extension-second-countable» (X := (sp23)))
private theorem fact225 : ¬(BaireSpace (sp9)) :=
  propLogic35 _ _ fact147 («conditional_rule.open-extension-baire» (X := (sp23)))
private theorem fact226 : T0Space (sp9) :=
  propLogic36 _ _ fact148 («conditional_rule.open-extension-t0» (X := (sp23)))
private theorem fact227 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic35 _ _ fact151 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition228 : Nonempty (sp55) := by
  have h507 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  let : Nonempty TopologyByExample.TwoLimitSequence := h507
  have h508 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition150
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h508
  have h506 : Nonempty (sp55) := inferInstance
  exact h506
private theorem fact229 : ¬(T1Space (sp32)) :=
  have _h509 : Nonempty (sp55) := condition228
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact230 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h512 : Nonempty (sp55) := condition228
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact231 : ¬(T2Space (sp32)) :=
  have _h515 : Nonempty (sp55) := condition228
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact232 : TopologyByExample.DSpace (sp32) :=
  propLogic36 _ _ fact155 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact233 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic35 _ _ fact156 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact234 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic35 _ _ fact157 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact235 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic35 _ _ fact158 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact236 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic35 _ _ fact159 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact237 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic35 _ _ fact160 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact238 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic35 _ _ fact161 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact239 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic35 _ _ fact162 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact240 : CompactSpace (sp32) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact241 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic35 _ _ fact164 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact242 : ¬(PrespectralSpace (sp32)) :=
  propLogic35 _ _ fact165 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact243 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic35 _ _ fact166 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact244 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic35 _ _ fact167 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact245 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h544 : Nonempty (sp55) := condition228
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact246 : ¬(Finite (sp32)) :=
  propLogic35 _ _ fact169 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact247 : Countable (sp32) :=
  propLogic36 _ _ fact170 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact248 : ¬(FirstCountableTopology (sp32)) :=
  propLogic35 _ _ fact171 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact249 : ¬(SecondCountableTopology (sp32)) :=
  propLogic35 _ _ fact172 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact250 : ¬(BaireSpace (sp32)) :=
  propLogic35 _ _ fact173 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact251 : T0Space (sp32) :=
  propLogic36 _ _ fact174 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact252 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic58 _ _ _ Shared03.fact893 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact253 : ¬(T1Space (sp11)) :=
  propLogic58 _ _ _ Shared03.fact894 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact254 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic58 _ _ _ Shared03.fact889 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact255 : ¬(T2Space (sp11)) :=
  propLogic58 _ _ _ Shared03.fact895 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact256 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic58 _ _ _ Shared03.fact885 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact257 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic58 _ _ _ Shared03.fact888 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact258 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic58 _ _ _ Shared03.fact892 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact259 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic58 _ _ _ Shared03.fact876 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact260 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic67 _ _ _ Shared03.fact1094 Shared01.fact972 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact261 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic65 _ _ _ Shared03.fact891 fact260 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact262 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic58 _ _ _ Shared03.fact878 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact263 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic66 _ _ _ Shared03.fact508 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact264 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic61 _ _ _ fact263 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact265 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic67 _ _ _ Shared03.fact523 Shared01.fact945 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact266 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic65 _ _ _ Shared03.fact884 fact265 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact267 : ¬(CompactSpace (sp11)) :=
  propLogic58 _ _ _ Shared03.fact882 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact268 : LocallyCompactSpace (sp35) :=
  propLogic67 _ _ _ Shared03.fact513 Shared01.fact961 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact269 : LocallyCompactSpace (sp11) :=
  propLogic65 _ _ _ Shared03.fact883 fact268 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact270 : ¬(PrespectralSpace (sp11)) :=
  propLogic58 _ _ _ Shared03.fact877 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact271 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic69 _ _ _ Shared01.fact925 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact272 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic61 _ _ _ fact271 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact273 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic58 _ _ _ Shared03.fact890 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact274 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic58 _ _ _ Shared03.fact896 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact275 : ¬(Finite (sp11)) :=
  propLogic58 _ _ _ Shared03.fact886 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact276 : ¬(Countable (sp11)) :=
  propLogic58 _ _ _ Shared03.fact875 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact277 : FirstCountableTopology (sp35) :=
  propLogic67 _ _ _ Shared03.fact527 Shared01.fact957 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact278 : FirstCountableTopology (sp11) :=
  propLogic65 _ _ _ Shared03.fact887 fact277 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact279 : ¬(SecondCountableTopology (sp35)) :=
  propLogic69 _ _ _ Shared01.fact976 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact280 : ¬(SecondCountableTopology (sp11)) :=
  propLogic61 _ _ _ fact279 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact281 : ¬(BaireSpace (sp11)) :=
  propLogic58 _ _ _ Shared03.fact879 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact282 : T0Space (sp35) :=
  propLogic67 _ _ _ Shared03.fact503 Shared01.fact983 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact283 : T0Space (sp11) :=
  propLogic65 _ _ _ Shared03.fact873 fact282 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp35)))
private theorem fact284 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic35 _ _ fact252 («conditional_rule.open-extension-t-d» (X := (sp11)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition285 : Nonempty TopologyByExample.RealScottSpace := by
  have h626 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h626
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition286 : Nonempty (sp11) := by
  have h627 : Nonempty TopologyByExample.RealScottSpace := condition285
  let : Nonempty TopologyByExample.RealScottSpace := h627
  have h625 : Nonempty (sp11) := inferInstance
  exact h625
private theorem fact287 : ¬(T1Space (sp1)) :=
  have _h628 : Nonempty (sp11) := condition286
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp11)))
private theorem fact288 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h631 : Nonempty (sp11) := condition286
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp11)))
private theorem fact289 : ¬(T2Space (sp1)) :=
  have _h634 : Nonempty (sp11) := condition286
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp11)))
private theorem fact290 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic35 _ _ fact256 («conditional_rule.open-extension-d-space» (X := (sp11)))
private theorem fact291 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic35 _ _ fact257 («conditional_rule.open-extension-well-filtered» (X := (sp11)))
private theorem fact292 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic35 _ _ fact258 («conditional_rule.open-extension-sober» (X := (sp11)))
private theorem fact293 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic35 _ _ fact259 («conditional_rule.open-extension-alexandrov» (X := (sp11)))
private theorem fact294 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic36 _ _ fact261 («conditional_rule.open-extension-scott» (X := (sp11)))
private theorem fact295 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic35 _ _ fact262 («conditional_rule.open-extension-b-space» (X := (sp11)))
private theorem fact296 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic35 _ _ fact264 («conditional_rule.open-extension-c-space» (X := (sp11)))
private theorem fact297 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic36 _ _ fact266 («conditional_rule.open-extension-core-compact» (X := (sp11)))
private theorem fact298 : CompactSpace (sp1) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp11)))
private theorem fact299 : LocallyCompactSpace (sp1) :=
  propLogic36 _ _ fact269 («conditional_rule.open-extension-locally-compact» (X := (sp11)))
private theorem fact300 : ¬(PrespectralSpace (sp1)) :=
  propLogic35 _ _ fact270 («conditional_rule.open-extension-compact-open-basis» (X := (sp11)))
private theorem fact301 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic35 _ _ fact272 («conditional_rule.open-extension-coherent» (X := (sp11)))
private theorem fact302 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic35 _ _ fact273 («conditional_rule.open-extension-noetherian» (X := (sp11)))
private theorem fact303 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h663 : Nonempty (sp11) := condition286
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp11)))
private theorem fact304 : ¬(Finite (sp1)) :=
  propLogic35 _ _ fact275 («conditional_rule.open-extension-finite» (X := (sp11)))
private theorem fact305 : ¬(Countable (sp1)) :=
  propLogic35 _ _ fact276 («conditional_rule.open-extension-countable» (X := (sp11)))
private theorem fact306 : FirstCountableTopology (sp1) :=
  propLogic36 _ _ fact278 («conditional_rule.open-extension-first-countable» (X := (sp11)))
private theorem fact307 : ¬(SecondCountableTopology (sp1)) :=
  propLogic35 _ _ fact280 («conditional_rule.open-extension-second-countable» (X := (sp11)))
private theorem fact308 : ¬(BaireSpace (sp1)) :=
  propLogic35 _ _ fact281 («conditional_rule.open-extension-baire» (X := (sp11)))
private theorem fact309 : T0Space (sp1) :=
  propLogic36 _ _ fact283 («conditional_rule.open-extension-t0» (X := (sp11)))
private theorem fact310 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic66 _ _ _ Shared03.fact504 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact311 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic61 _ _ _ fact310 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact312 : ¬(T1Space (sp12)) :=
  propLogic58 _ _ _ Shared03.fact427 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact313 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic58 _ _ _ Shared02.fact184 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact314 : ¬(T2Space (sp12)) :=
  propLogic58 _ _ _ Shared02.fact192 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact315 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic58 _ _ _ Shared03.fact407 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact316 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic58 _ _ _ Shared03.fact421 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact317 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic58 _ _ _ Shared03.fact422 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact318 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic66 _ _ _ Shared03.fact505 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact319 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic61 _ _ _ fact318 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact320 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic65 _ _ _ Shared03.fact1014 fact260 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact321 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic66 _ _ _ Shared03.fact509 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact322 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic61 _ _ _ fact321 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact323 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic61 _ _ _ fact263 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact324 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic65 _ _ _ Shared03.fact404 fact265 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact325 : ¬(CompactSpace (sp35)) :=
  propLogic69 _ _ _ Shared01.fact929 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact326 : ¬(CompactSpace (sp12)) :=
  propLogic61 _ _ _ fact325 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact327 : LocallyCompactSpace (sp12) :=
  propLogic65 _ _ _ Shared03.fact403 fact268 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact328 : PrespectralSpace (sp35) :=
  propLogic67 _ _ _ Shared03.fact512 Shared01.fact939 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact329 : PrespectralSpace (sp12) :=
  propLogic65 _ _ _ Shared03.fact398 fact328 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact330 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic61 _ _ _ fact271 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact331 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic69 _ _ _ Shared01.fact964 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact332 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic61 _ _ _ fact331 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact333 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic58 _ _ _ Shared02.fact194 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact334 : ¬(Finite (sp12)) :=
  propLogic58 _ _ _ Shared02.fact182 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact335 : ¬(Countable (sp35)) :=
  propLogic69 _ _ _ Shared01.fact948 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact336 : ¬(Countable (sp12)) :=
  propLogic61 _ _ _ fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact337 : FirstCountableTopology (sp12) :=
  propLogic65 _ _ _ Shared03.fact410 fact277 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact338 : ¬(SecondCountableTopology (sp12)) :=
  propLogic61 _ _ _ fact279 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact339 : ¬(BaireSpace (sp12)) :=
  propLogic58 _ _ _ Shared03.fact389 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact340 : T0Space (sp12) :=
  propLogic65 _ _ _ Shared03.fact420 fact282 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp35)))
private theorem fact341 : TopologyByExample.TDSpace (sp33) :=
  propLogic65 _ _ _ Shared02.fact1013 Shared01.fact496 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact342 : ¬(T1Space (sp33)) :=
  propLogic61 _ _ _ Shared01.fact499 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact343 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic61 _ _ _ Shared01.fact486 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact344 : ¬(T2Space (sp33)) :=
  propLogic61 _ _ _ Shared01.fact501 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact345 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic61 _ _ _ Shared01.fact476 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact346 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic61 _ _ _ Shared01.fact502 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact347 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic61 _ _ _ Shared01.fact492 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact348 : ¬(AlexandrovDiscrete (Circle × Circle)) :=
  have _h755 : Nonempty Circle := condition40
  have _h756 : Nonempty Circle := condition40
  propLogic43 _ _ Shared03.fact5 («conditional_rule.product-alexandrov» (X := (Circle)) (Y := (Circle)))
private theorem fact349 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic58 _ _ _ fact348 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact350 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic61 _ _ _ Shared01.fact488 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact351 : ¬(TopologyByExample.BSpace (Circle × Circle)) :=
  have _h763 : Nonempty Circle := condition40
  have _h764 : Nonempty Circle := condition40
  propLogic43 _ _ Shared03.fact10 («conditional_rule.product-b-space» (X := (Circle)) (Y := (Circle)))
private theorem fact352 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic58 _ _ _ fact351 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact353 : ¬(TopologyByExample.CSpace (Circle × Circle)) :=
  have _h769 : Nonempty Circle := condition40
  have _h770 : Nonempty Circle := condition40
  propLogic43 _ _ Shared03.fact15 («conditional_rule.product-c-space» (X := (Circle)) (Y := (Circle)))
private theorem fact354 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic58 _ _ _ fact353 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact355 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic65 _ _ _ fact35 Shared01.fact471 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact356 : CompactSpace (sp33) :=
  propLogic65 _ _ _ Shared02.fact1001 Shared01.fact463 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact357 : LocallyCompactSpace (sp33) :=
  propLogic65 _ _ _ fact38 Shared01.fact487 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact358 : ¬(PrespectralSpace (sp33)) :=
  propLogic58 _ _ _ fact41 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact359 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic65 _ _ _ Shared02.fact1000 Shared01.fact460 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact360 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic58 _ _ _ fact44 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact361 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic61 _ _ _ Shared01.fact509 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact362 : ¬(Finite (sp33)) :=
  propLogic61 _ _ _ Shared01.fact479 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact363 : ¬(Countable (sp33)) :=
  propLogic61 _ _ _ Shared01.fact474 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact364 : FirstCountableTopology (Circle × Circle) :=
  propLogic45 _ _ Shared03.fact22 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact365 : FirstCountableTopology (sp33) :=
  propLogic65 _ _ _ fact364 Shared01.fact482 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact366 : ¬(SecondCountableTopology (sp33)) :=
  propLogic61 _ _ _ Shared01.fact490 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact367 : ¬(BaireSpace (sp33)) :=
  propLogic61 _ _ _ Shared01.fact453 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact368 : T0Space (sp33) :=
  propLogic65 _ _ _ Shared02.fact1016 Shared01.fact497 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact369 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic69 _ _ _ Shared00.fact956 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact370 : ¬(T1Space (sp53)) :=
  propLogic41 _ _ _ Shared03.fact427 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact371 : ¬(T1Space (sp36)) :=
  propLogic69 _ _ _ fact370 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact372 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic41 _ _ _ Shared02.fact184 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact373 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic69 _ _ _ fact372 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact374 : ¬(T2Space (sp53)) :=
  propLogic41 _ _ _ Shared02.fact192 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact375 : ¬(T2Space (sp36)) :=
  propLogic69 _ _ _ fact374 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact376 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic69 _ _ _ Shared00.fact943 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact377 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic69 _ _ _ Shared00.fact958 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact378 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic69 _ _ _ Shared00.fact955 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact379 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic69 _ _ _ Shared00.fact924 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact380 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic67 _ _ _ Shared03.fact84 Shared00.fact948 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact381 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic69 _ _ _ Shared00.fact925 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact382 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic69 _ _ _ Shared00.fact928 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact383 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic67 _ _ _ Shared03.fact77 Shared00.fact941 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact384 : ¬(CompactSpace (sp36)) :=
  propLogic66 _ _ _ Shared03.fact72 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact385 : LocallyCompactSpace (sp36) :=
  propLogic67 _ _ _ Shared03.fact76 Shared00.fact946 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact386 : PrespectralSpace (sp36) :=
  propLogic67 _ _ _ Shared03.fact73 Shared00.fact937 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact387 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic67 _ _ _ Shared03.fact70 Shared00.fact932 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact388 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic66 _ _ _ Shared03.fact82 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact389 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic41 _ _ _ Shared02.fact194 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact390 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic69 _ _ _ fact389 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact391 : ¬(Finite (sp36)) :=
  propLogic66 _ _ _ Shared03.fact71 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact392 : ¬(Countable (sp36)) :=
  propLogic66 _ _ _ Shared03.fact78 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact393 : FirstCountableTopology (sp36) :=
  propLogic67 _ _ _ Shared03.fact81 Shared00.fact945 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact394 : ¬(SecondCountableTopology (sp36)) :=
  propLogic66 _ _ _ Shared03.fact85 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact395 : ¬(BaireSpace (sp36)) :=
  propLogic69 _ _ _ Shared00.fact927 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact396 : T0Space (sp36) :=
  propLogic67 _ _ _ Shared03.fact87 Shared00.fact957 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp53)))
private theorem fact397 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic66 _ _ _ Shared03.fact893 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact398 : ¬(T1Space (sp18)) :=
  propLogic66 _ _ _ Shared03.fact894 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact399 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic66 _ _ _ Shared03.fact889 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact400 : ¬(T2Space (sp18)) :=
  propLogic66 _ _ _ Shared03.fact895 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact401 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic66 _ _ _ Shared03.fact885 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact402 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic66 _ _ _ Shared03.fact888 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact403 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic66 _ _ _ Shared03.fact892 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact404 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic66 _ _ _ Shared03.fact876 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact405 : TopologyByExample.ScottTopologySpace (sp54) :=
  propLogic42 _ _ _ Shared02.fact357 Shared03.fact1094 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact406 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic67 _ _ _ Shared03.fact891 fact405 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact407 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic66 _ _ _ Shared03.fact878 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact408 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic40 _ _ _ Shared03.fact508 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact409 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic69 _ _ _ fact408 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact410 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic42 _ _ _ Shared03.fact734 Shared03.fact523 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact411 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic67 _ _ _ Shared03.fact884 fact410 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact412 : ¬(CompactSpace (sp18)) :=
  propLogic66 _ _ _ Shared03.fact882 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact413 : LocallyCompactSpace (sp54) :=
  propLogic42 _ _ _ Shared03.fact733 Shared03.fact513 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact414 : LocallyCompactSpace (sp18) :=
  propLogic67 _ _ _ Shared03.fact883 fact413 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact415 : ¬(PrespectralSpace (sp18)) :=
  propLogic66 _ _ _ Shared03.fact877 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact416 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic41 _ _ _ Shared03.fact727 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact417 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic69 _ _ _ fact416 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact418 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic66 _ _ _ Shared03.fact890 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact419 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic66 _ _ _ Shared03.fact896 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact420 : ¬(Finite (sp18)) :=
  propLogic66 _ _ _ Shared03.fact886 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact421 : ¬(Countable (sp18)) :=
  propLogic66 _ _ _ Shared03.fact875 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact422 : FirstCountableTopology (sp54) :=
  propLogic42 _ _ _ Shared03.fact741 Shared03.fact527 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact423 : FirstCountableTopology (sp18) :=
  propLogic67 _ _ _ Shared03.fact887 fact422 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact424 : SecondCountableTopology (sp54) :=
  propLogic42 _ _ _ Shared03.fact750 Shared03.fact526 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact425 : SecondCountableTopology (sp18) :=
  propLogic67 _ _ _ Shared03.fact874 fact424 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact426 : ¬(BaireSpace (sp18)) :=
  propLogic66 _ _ _ Shared03.fact879 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact427 : T0Space (sp54) :=
  propLogic42 _ _ _ Shared03.fact755 Shared03.fact503 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact428 : T0Space (sp18) :=
  propLogic67 _ _ _ Shared03.fact873 fact427 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact429 : TopologyByExample.TDSpace (sp40) :=
  propLogic65 _ _ _ Shared02.fact1013 Shared03.fact571 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact430 : ¬(T1Space (sp40)) :=
  propLogic61 _ _ _ Shared03.fact574 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact431 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic61 _ _ _ Shared03.fact563 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact432 : ¬(T2Space (sp40)) :=
  propLogic61 _ _ _ Shared03.fact576 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact433 : TopologyByExample.DSpace (sp40) :=
  propLogic65 _ _ _ Shared02.fact1009 Shared03.fact556 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact434 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic61 _ _ _ Shared03.fact577 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact435 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic61 _ _ _ Shared03.fact570 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact436 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic61 _ _ _ Shared03.fact539 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact437 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic61 _ _ _ Shared03.fact567 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact438 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic61 _ _ _ Shared03.fact542 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact439 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic61 _ _ _ Shared03.fact544 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact440 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic65 _ _ _ fact35 Shared03.fact553 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact441 : CompactSpace (sp40) :=
  propLogic65 _ _ _ Shared02.fact1001 Shared03.fact547 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact442 : LocallyCompactSpace (sp40) :=
  propLogic65 _ _ _ fact38 Shared03.fact564 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact443 : ¬(PrespectralSpace (sp40)) :=
  propLogic58 _ _ _ fact41 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact444 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic61 _ _ _ Shared03.fact545 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact445 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic61 _ _ _ Shared03.fact565 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact446 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic61 _ _ _ Shared03.fact580 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact447 : ¬(Finite (sp40)) :=
  propLogic61 _ _ _ Shared03.fact560 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact448 : ¬(Countable (sp40)) :=
  propLogic58 _ _ _ Shared02.fact1006 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact449 : FirstCountableTopology (sp40) :=
  propLogic65 _ _ _ fact364 Shared03.fact561 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact450 : SecondCountableTopology (Circle × Circle) :=
  propLogic45 _ _ Shared03.fact25 Shared03.fact25 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact451 : SecondCountableTopology (sp40) :=
  propLogic65 _ _ _ fact450 Shared03.fact569 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact452 : ¬(BaireSpace (sp40)) :=
  propLogic61 _ _ _ Shared03.fact543 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact453 : T0Space (sp40) :=
  propLogic65 _ _ _ Shared02.fact1016 Shared03.fact572 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact454 : TopologyByExample.TDSpace (sp42) :=
  propLogic65 _ _ _ Shared02.fact1013 Shared03.fact349 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact455 : T1Space (sp42) :=
  propLogic65 _ _ _ Shared02.fact1017 Shared00.fact588 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact456 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic61 _ _ _ Shared00.fact578 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact457 : ¬(T2Space (sp42)) :=
  propLogic61 _ _ _ Shared00.fact590 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact458 : TopologyByExample.DSpace (sp42) :=
  propLogic65 _ _ _ Shared02.fact1009 Shared03.fact322 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact459 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact357 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact460 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact345 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact461 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic61 _ _ _ Shared03.fact299 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact462 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact339 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact463 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact303 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact464 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact312 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact465 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic65 _ _ _ fact35 Shared00.fact568 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact466 : CompactSpace (sp42) :=
  propLogic65 _ _ _ Shared02.fact1001 Shared00.fact566 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact467 : LocallyCompactSpace (sp42) :=
  propLogic65 _ _ _ fact38 Shared00.fact579 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact468 : ¬(PrespectralSpace (sp42)) :=
  propLogic58 _ _ _ fact41 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact469 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact315 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact470 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact336 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact471 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic61 _ _ _ Shared00.fact592 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact472 : ¬(Finite (sp42)) :=
  propLogic61 _ _ _ Shared03.fact325 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact473 : ¬(Countable (sp42)) :=
  propLogic61 _ _ _ Shared03.fact318 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact474 : FirstCountableTopology (sp42) :=
  propLogic65 _ _ _ fact364 Shared03.fact331 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact475 : SecondCountableTopology (sp42) :=
  propLogic65 _ _ _ fact450 Shared03.fact341 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact476 : ¬(BaireSpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact310 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact477 : T0Space (sp42) :=
  propLogic65 _ _ _ Shared02.fact1016 Shared03.fact353 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact478 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic35 _ _ fact397 («conditional_rule.open-extension-t-d» (X := (sp18)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition479 : Nonempty (sp18) := by
  have h1023 : Nonempty TopologyByExample.RealScottSpace := condition285
  let : Nonempty TopologyByExample.RealScottSpace := h1023
  have h1022 : Nonempty (sp18) := inferInstance
  exact h1022
private theorem fact480 : ¬(T1Space (sp7)) :=
  have _h1024 : Nonempty (sp18) := condition479
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp18)))
private theorem fact481 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h1027 : Nonempty (sp18) := condition479
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp18)))
private theorem fact482 : ¬(T2Space (sp7)) :=
  have _h1030 : Nonempty (sp18) := condition479
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp18)))
private theorem fact483 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic35 _ _ fact401 («conditional_rule.open-extension-d-space» (X := (sp18)))
private theorem fact484 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic35 _ _ fact402 («conditional_rule.open-extension-well-filtered» (X := (sp18)))
private theorem fact485 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic35 _ _ fact403 («conditional_rule.open-extension-sober» (X := (sp18)))
private theorem fact486 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic35 _ _ fact404 («conditional_rule.open-extension-alexandrov» (X := (sp18)))
private theorem fact487 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic36 _ _ fact406 («conditional_rule.open-extension-scott» (X := (sp18)))
private theorem fact488 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic35 _ _ fact407 («conditional_rule.open-extension-b-space» (X := (sp18)))
private theorem fact489 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic35 _ _ fact409 («conditional_rule.open-extension-c-space» (X := (sp18)))
private theorem fact490 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic36 _ _ fact411 («conditional_rule.open-extension-core-compact» (X := (sp18)))
private theorem fact491 : CompactSpace (sp7) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp18)))
private theorem fact492 : LocallyCompactSpace (sp7) :=
  propLogic36 _ _ fact414 («conditional_rule.open-extension-locally-compact» (X := (sp18)))
private theorem fact493 : ¬(PrespectralSpace (sp7)) :=
  propLogic35 _ _ fact415 («conditional_rule.open-extension-compact-open-basis» (X := (sp18)))
private theorem fact494 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic35 _ _ fact417 («conditional_rule.open-extension-coherent» (X := (sp18)))
private theorem fact495 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic35 _ _ fact418 («conditional_rule.open-extension-noetherian» (X := (sp18)))
private theorem fact496 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h1059 : Nonempty (sp18) := condition479
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact497 : ¬(Finite (sp7)) :=
  propLogic35 _ _ fact420 («conditional_rule.open-extension-finite» (X := (sp18)))
private theorem fact498 : ¬(Countable (sp7)) :=
  propLogic35 _ _ fact421 («conditional_rule.open-extension-countable» (X := (sp18)))
private theorem fact499 : FirstCountableTopology (sp7) :=
  propLogic36 _ _ fact423 («conditional_rule.open-extension-first-countable» (X := (sp18)))
private theorem fact500 : SecondCountableTopology (sp7) :=
  propLogic36 _ _ fact425 («conditional_rule.open-extension-second-countable» (X := (sp18)))
private theorem fact501 : ¬(BaireSpace (sp7)) :=
  propLogic35 _ _ fact426 («conditional_rule.open-extension-baire» (X := (sp18)))
private theorem fact502 : T0Space (sp7) :=
  propLogic36 _ _ fact428 («conditional_rule.open-extension-t0» (X := (sp18)))
private theorem fact503 : ¬(T1Space (sp48)) :=
  propLogic41 _ _ _ Shared03.fact894 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact504 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact889 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact505 : ¬(T2Space (sp48)) :=
  propLogic41 _ _ _ Shared03.fact895 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact506 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact890 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact507 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact896 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact508 : ¬(Finite (sp48)) :=
  propLogic41 _ _ _ Shared03.fact886 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact509 : ¬(Countable (sp48)) :=
  propLogic41 _ _ _ Shared03.fact875 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact510 : SecondCountableTopology (sp48) :=
  propLogic42 _ _ _ Shared03.fact874 Shared03.fact526 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact511 : TopologyByExample.TDSpace (sp65) :=
  propLogic42 _ _ _ Shared02.fact1013 Shared03.fact424 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact512 : ¬(T1Space (sp65)) :=
  propLogic40 _ _ _ Shared03.fact427 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact513 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic40 _ _ _ Shared02.fact184 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact514 : ¬(T2Space (sp65)) :=
  propLogic40 _ _ _ Shared02.fact192 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact515 : ¬(TopologyByExample.DSpace (sp65)) :=
  propLogic40 _ _ _ Shared03.fact407 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact516 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic40 _ _ _ Shared03.fact421 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact517 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic40 _ _ _ Shared03.fact422 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact518 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic41 _ _ _ fact348 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact519 : ¬(TopologyByExample.ScottTopologySpace (Circle × Circle)) :=
  have _h1107 : Nonempty Circle := condition40
  have _h1108 : Nonempty Circle := condition40
  propLogic46 _ _ _ Shared03.fact27 («conditional_rule.product-scott-transfers» (X := (Circle)) (Y := (Circle)))
private theorem fact520 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic41 _ _ _ fact519 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact521 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic41 _ _ _ fact351 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact522 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic41 _ _ _ fact353 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact523 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic42 _ _ _ fact35 Shared03.fact404 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact524 : CompactSpace (sp65) :=
  propLogic42 _ _ _ Shared02.fact1001 Shared03.fact395 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact525 : LocallyCompactSpace (sp65) :=
  propLogic42 _ _ _ fact38 Shared03.fact403 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact526 : ¬(PrespectralSpace (sp65)) :=
  propLogic41 _ _ _ fact41 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact527 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic42 _ _ _ Shared02.fact1000 Shared03.fact1003 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact528 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic41 _ _ _ fact44 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact529 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic40 _ _ _ Shared02.fact194 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact530 : ¬(Finite (sp65)) :=
  propLogic40 _ _ _ Shared02.fact182 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact531 : ¬(Countable (sp65)) :=
  propLogic41 _ _ _ Shared02.fact1006 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact532 : FirstCountableTopology (sp65) :=
  propLogic42 _ _ _ fact364 Shared03.fact410 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact533 : SecondCountableTopology (sp65) :=
  propLogic42 _ _ _ fact450 Shared03.fact418 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact534 : ¬(BaireSpace (sp65)) :=
  propLogic40 _ _ _ Shared03.fact389 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact535 : T0Space (sp65) :=
  propLogic42 _ _ _ Shared02.fact1016 Shared03.fact420 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact536 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic61 _ _ _ Shared03.fact954 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact537 : ¬(T1Space (sp46)) :=
  propLogic61 _ _ _ Shared01.fact530 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact538 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic61 _ _ _ Shared01.fact523 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact539 : ¬(T2Space (sp46)) :=
  propLogic61 _ _ _ Shared01.fact531 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact540 : TopologyByExample.DSpace (sp46) :=
  propLogic65 _ _ _ Shared02.fact1009 Shared03.fact935 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact541 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic61 _ _ _ Shared03.fact958 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact542 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic61 _ _ _ Shared03.fact952 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact543 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic61 _ _ _ Shared01.fact510 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact544 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic61 _ _ _ Shared01.fact525 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact545 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic61 _ _ _ Shared01.fact511 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact546 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic61 _ _ _ Shared01.fact513 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact547 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic65 _ _ _ fact35 Shared03.fact930 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact548 : CompactSpace (sp46) :=
  propLogic65 _ _ _ Shared02.fact1001 Shared03.fact917 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact549 : LocallyCompactSpace (sp46) :=
  propLogic65 _ _ _ fact38 Shared03.fact942 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact550 : ¬(PrespectralSpace (sp46)) :=
  propLogic58 _ _ _ fact41 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact551 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic65 _ _ _ Shared02.fact1000 Shared03.fact914 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact552 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic58 _ _ _ fact44 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact553 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic61 _ _ _ Shared01.fact533 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact554 : ¬(Finite (sp46)) :=
  propLogic61 _ _ _ Shared01.fact521 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact555 : ¬(Countable (sp46)) :=
  propLogic58 _ _ _ Shared02.fact1006 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact556 : FirstCountableTopology (sp46) :=
  propLogic65 _ _ _ fact364 Shared03.fact940 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact557 : SecondCountableTopology (sp46) :=
  propLogic65 _ _ _ fact450 Shared03.fact950 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact558 : ¬(BaireSpace (sp46)) :=
  propLogic61 _ _ _ Shared01.fact512 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact559 : T0Space (sp46) :=
  propLogic65 _ _ _ Shared02.fact1016 Shared03.fact956 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact560 : TopologyByExample.TDSpace (sp67) :=
  propLogic42 _ _ _ Shared02.fact1013 Shared03.fact347 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact561 : T1Space (sp67) :=
  propLogic42 _ _ _ Shared02.fact1017 Shared03.fact306 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact562 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic40 _ _ _ Shared03.fact562 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact563 : ¬(T2Space (sp67)) :=
  propLogic40 _ _ _ Shared03.fact575 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact564 : TopologyByExample.DSpace (sp67) :=
  propLogic42 _ _ _ Shared02.fact1009 Shared03.fact320 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact565 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic40 _ _ _ Shared03.fact343 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact566 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic40 _ _ _ Shared03.fact344 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact567 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic40 _ _ _ Shared03.fact538 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact568 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic40 _ _ _ Shared03.fact566 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact569 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic40 _ _ _ Shared03.fact541 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact570 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic40 _ _ _ Shared03.fact540 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact571 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic42 _ _ _ fact35 Shared03.fact552 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact572 : CompactSpace (sp67) :=
  propLogic42 _ _ _ Shared02.fact1001 Shared03.fact546 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact573 : LocallyCompactSpace (sp67) :=
  propLogic42 _ _ _ fact38 Shared03.fact551 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact574 : ¬(PrespectralSpace (sp67)) :=
  propLogic41 _ _ _ fact41 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact575 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic42 _ _ _ Shared02.fact1000 Shared01.fact158 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact576 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic41 _ _ _ fact44 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact577 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic40 _ _ _ Shared03.fact579 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact578 : ¬(Finite (sp67)) :=
  propLogic40 _ _ _ Shared03.fact559 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact579 : ¬(Countable (sp67)) :=
  propLogic41 _ _ _ Shared02.fact1006 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact580 : FirstCountableTopology (sp67) :=
  propLogic42 _ _ _ fact364 Shared03.fact328 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact581 : SecondCountableTopology (sp67) :=
  propLogic42 _ _ _ fact450 Shared03.fact327 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact582 : ¬(BaireSpace (sp67)) :=
  propLogic40 _ _ _ Shared03.fact309 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact583 : T0Space (sp67) :=
  propLogic42 _ _ _ Shared02.fact1016 Shared03.fact351 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact584 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic35 _ _ Shared03.fact1097 («conditional_rule.open-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition585 : Nonempty (sp48) := by
  have h1241 : Nonempty TopologyByExample.RealScottSpace := condition285
  let : Nonempty TopologyByExample.RealScottSpace := h1241
  have h1240 : Nonempty (sp48) := inferInstance
  exact h1240
private theorem fact586 : ¬(T1Space (sp29)) :=
  have _h1242 : Nonempty (sp48) := condition585
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp48)))
private theorem fact587 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h1245 : Nonempty (sp48) := condition585
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp48)))
private theorem fact588 : ¬(T2Space (sp29)) :=
  have _h1248 : Nonempty (sp48) := condition585
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp48)))
private theorem fact589 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic35 _ _ Shared03.fact1091 («conditional_rule.open-extension-d-space» (X := (sp48)))
private theorem fact590 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic35 _ _ Shared03.fact1099 («conditional_rule.open-extension-well-filtered» (X := (sp48)))
private theorem fact591 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic35 _ _ Shared03.fact1096 («conditional_rule.open-extension-sober» (X := (sp48)))
private theorem fact592 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic35 _ _ Shared03.fact1082 («conditional_rule.open-extension-alexandrov» (X := (sp48)))
private theorem fact593 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic36 _ _ Shared03.fact1095 («conditional_rule.open-extension-scott» (X := (sp48)))
private theorem fact594 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic35 _ _ Shared03.fact1083 («conditional_rule.open-extension-b-space» (X := (sp48)))
private theorem fact595 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic35 _ _ Shared03.fact1085 («conditional_rule.open-extension-c-space» (X := (sp48)))
private theorem fact596 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic36 _ _ Shared03.fact1090 («conditional_rule.open-extension-core-compact» (X := (sp48)))
private theorem fact597 : CompactSpace (sp29) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp48)))
private theorem fact598 : LocallyCompactSpace (sp29) :=
  propLogic36 _ _ Shared03.fact1093 («conditional_rule.open-extension-locally-compact» (X := (sp48)))
private theorem fact599 : ¬(PrespectralSpace (sp29)) :=
  propLogic35 _ _ Shared03.fact1089 («conditional_rule.open-extension-compact-open-basis» (X := (sp48)))
private theorem fact600 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic36 _ _ Shared03.fact1087 («conditional_rule.open-extension-coherent» (X := (sp48)))
private theorem fact601 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic35 _ _ fact506 («conditional_rule.open-extension-noetherian» (X := (sp48)))
private theorem fact602 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h1277 : Nonempty (sp48) := condition585
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact603 : ¬(Finite (sp29)) :=
  propLogic35 _ _ fact508 («conditional_rule.open-extension-finite» (X := (sp48)))
private theorem fact604 : ¬(Countable (sp29)) :=
  propLogic35 _ _ fact509 («conditional_rule.open-extension-countable» (X := (sp48)))
private theorem fact605 : FirstCountableTopology (sp29) :=
  propLogic36 _ _ Shared03.fact1092 («conditional_rule.open-extension-first-countable» (X := (sp48)))
private theorem fact606 : SecondCountableTopology (sp29) :=
  propLogic36 _ _ fact510 («conditional_rule.open-extension-second-countable» (X := (sp48)))
private theorem fact607 : ¬(BaireSpace (sp29)) :=
  propLogic35 _ _ Shared03.fact1084 («conditional_rule.open-extension-baire» (X := (sp48)))
private theorem fact608 : T0Space (sp29) :=
  propLogic36 _ _ Shared03.fact1098 («conditional_rule.open-extension-t0» (X := (sp48)))
private theorem fact609 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact504 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact610 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic61 _ _ _ fact609 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact611 : ¬(T1Space (sp3)) :=
  propLogic58 _ _ _ Shared03.fact427 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact612 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic58 _ _ _ Shared02.fact184 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact613 : ¬(T2Space (sp3)) :=
  propLogic58 _ _ _ Shared02.fact192 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact614 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic58 _ _ _ Shared03.fact407 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact615 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic58 _ _ _ Shared03.fact421 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact616 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic58 _ _ _ Shared03.fact422 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact617 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic66 _ _ _ Shared03.fact505 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact618 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic61 _ _ _ fact617 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact619 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic67 _ _ _ Shared03.fact1094 Shared03.fact1050 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact620 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic65 _ _ _ Shared03.fact1014 fact619 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact621 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact509 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact622 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic61 _ _ _ fact621 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact623 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact508 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact624 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic61 _ _ _ fact623 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact625 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic67 _ _ _ Shared03.fact523 Shared03.fact1035 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact626 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic65 _ _ _ Shared03.fact404 fact625 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact627 : ¬(CompactSpace (sp14)) :=
  propLogic69 _ _ _ Shared03.fact1031 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact628 : ¬(CompactSpace (sp3)) :=
  propLogic61 _ _ _ fact627 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact629 : LocallyCompactSpace (sp14) :=
  propLogic67 _ _ _ Shared03.fact513 Shared03.fact1044 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact630 : LocallyCompactSpace (sp3) :=
  propLogic65 _ _ _ Shared03.fact403 fact629 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact631 : PrespectralSpace (sp14) :=
  propLogic67 _ _ _ Shared03.fact512 Shared03.fact1033 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact632 : PrespectralSpace (sp3) :=
  propLogic65 _ _ _ Shared03.fact398 fact631 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact633 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic69 _ _ _ Shared03.fact1029 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact634 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic61 _ _ _ fact633 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact635 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic69 _ _ _ Shared03.fact1046 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact636 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic61 _ _ _ fact635 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact637 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic58 _ _ _ Shared02.fact194 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact638 : ¬(Finite (sp3)) :=
  propLogic58 _ _ _ Shared02.fact182 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact639 : Countable TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instCountable
private theorem fact640 : Countable (sp14) :=
  propLogic67 _ _ _ fact639 Shared03.fact1037 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact641 : Countable (sp3) :=
  propLogic65 _ _ _ Shared03.fact417 fact640 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact642 : FirstCountableTopology (sp14) :=
  propLogic67 _ _ _ Shared03.fact527 Shared03.fact1041 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact643 : FirstCountableTopology (sp3) :=
  propLogic65 _ _ _ Shared03.fact410 fact642 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact644 : SecondCountableTopology (sp14) :=
  propLogic67 _ _ _ Shared03.fact526 Shared03.fact1052 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact645 : SecondCountableTopology (sp3) :=
  propLogic65 _ _ _ Shared03.fact418 fact644 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact646 : ¬(BaireSpace (sp3)) :=
  propLogic58 _ _ _ Shared03.fact389 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact647 : T0Space (sp14) :=
  propLogic67 _ _ _ Shared03.fact503 Shared03.fact1055 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact648 : T0Space (sp3) :=
  propLogic65 _ _ _ Shared03.fact420 fact647 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact649 : TopologyByExample.TDSpace (sp63) :=
  propLogic42 _ _ _ Shared03.fact347 Shared02.fact681 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact650 : T1Space (sp63) :=
  propLogic42 _ _ _ Shared03.fact306 Shared02.fact671 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact651 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact562 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact652 : ¬(T2Space (sp63)) :=
  propLogic41 _ _ _ Shared03.fact575 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact653 : TopologyByExample.DSpace (sp63) :=
  propLogic42 _ _ _ Shared03.fact320 Shared02.fact672 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact654 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact343 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact655 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact344 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact656 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic41 _ _ _ Shared03.fact538 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact657 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact566 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact658 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact541 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact659 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact540 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact660 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic42 _ _ _ Shared03.fact552 Shared02.fact665 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact661 : CompactSpace (sp63) :=
  propLogic42 _ _ _ Shared03.fact546 Shared02.fact660 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact662 : LocallyCompactSpace (sp63) :=
  propLogic42 _ _ _ Shared03.fact551 Shared02.fact664 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact663 : PrespectralSpace (sp63) :=
  propLogic42 _ _ _ Shared03.fact549 Shared02.fact662 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact664 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  propLogic40 _ _ _ Shared02.fact658 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact665 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic40 _ _ _ Shared02.fact1020 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact666 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact579 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact667 : ¬(Finite (sp63)) :=
  propLogic41 _ _ _ Shared03.fact559 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact668 : Countable (sp63) :=
  propLogic42 _ _ _ Shared03.fact305 Shared02.fact669 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact669 : FirstCountableTopology (sp63) :=
  propLogic42 _ _ _ Shared03.fact328 Shared02.fact717 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact670 : SecondCountableTopology (sp63) :=
  propLogic42 _ _ _ Shared03.fact327 Shared02.fact667 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact671 : ¬(BaireSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact309 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact672 : T0Space (sp63) :=
  propLogic42 _ _ _ Shared03.fact351 Shared02.fact683 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact673 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic69 _ _ _ Shared00.fact956 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact674 : ¬(T1Space (sp22)) :=
  propLogic66 _ _ _ Shared03.fact760 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact675 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic66 _ _ _ Shared03.fact743 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact676 : ¬(T2Space (sp22)) :=
  propLogic66 _ _ _ Shared03.fact762 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact677 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic69 _ _ _ Shared00.fact943 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact678 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic69 _ _ _ Shared00.fact958 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact679 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic69 _ _ _ Shared00.fact955 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact680 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic69 _ _ _ Shared00.fact924 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact681 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic67 _ _ _ Shared02.fact357 Shared00.fact948 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact682 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic69 _ _ _ Shared00.fact925 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact683 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic69 _ _ _ Shared00.fact928 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact684 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic67 _ _ _ Shared03.fact734 Shared00.fact941 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact685 : CompactSpace (sp22) :=
  propLogic67 _ _ _ Shared03.fact729 Shared00.fact935 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact686 : LocallyCompactSpace (sp22) :=
  propLogic67 _ _ _ Shared03.fact733 Shared00.fact946 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact687 : PrespectralSpace (sp22) :=
  propLogic67 _ _ _ Shared03.fact731 Shared00.fact937 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact688 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic66 _ _ _ Shared03.fact727 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact689 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic66 _ _ _ Shared03.fact746 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact690 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic66 _ _ _ Shared03.fact767 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact691 : ¬(Finite (sp22)) :=
  propLogic66 _ _ _ Shared03.fact739 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact692 : Countable (sp53) :=
  propLogic42 _ _ _ Shared03.fact417 fact639 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact693 : Countable (sp22) :=
  propLogic67 _ _ _ Shared03.fact749 fact692 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact694 : FirstCountableTopology (sp22) :=
  propLogic67 _ _ _ Shared03.fact741 Shared00.fact945 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact695 : SecondCountableTopology (sp22) :=
  propLogic67 _ _ _ Shared03.fact750 Shared00.fact951 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact696 : ¬(BaireSpace (sp22)) :=
  propLogic69 _ _ _ Shared00.fact927 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact697 : T0Space (sp22) :=
  propLogic67 _ _ _ Shared03.fact755 Shared00.fact957 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp53)))
private theorem fact698 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic61 _ _ _ Shared00.fact956 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact699 : ¬(T1Space (sp21)) :=
  propLogic58 _ _ _ Shared03.fact200 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact700 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic58 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact701 : ¬(T2Space (sp21)) :=
  propLogic58 _ _ _ Shared03.fact201 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact702 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic61 _ _ _ Shared00.fact943 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact703 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic61 _ _ _ Shared00.fact958 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact704 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic61 _ _ _ Shared00.fact955 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact705 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic61 _ _ _ Shared00.fact924 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact706 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic65 _ _ _ Shared03.fact193 Shared00.fact948 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact707 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic61 _ _ _ Shared00.fact925 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact708 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic61 _ _ _ Shared00.fact928 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact709 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic65 _ _ _ Shared03.fact180 Shared00.fact941 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact710 : ¬(CompactSpace (sp21)) :=
  propLogic58 _ _ _ Shared03.fact176 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact711 : LocallyCompactSpace (sp21) :=
  propLogic65 _ _ _ Shared03.fact179 Shared00.fact946 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact712 : PrespectralSpace (sp21) :=
  propLogic65 _ _ _ Shared03.fact177 Shared00.fact937 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact713 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic65 _ _ _ Shared03.fact173 Shared00.fact932 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact714 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic58 _ _ _ Shared03.fact189 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact715 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic58 _ _ _ Shared03.fact187 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact716 : ¬(Finite (sp21)) :=
  propLogic58 _ _ _ Shared03.fact183 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact717 : Countable (sp21) :=
  propLogic65 _ _ _ Shared03.fact181 fact692 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact718 : FirstCountableTopology (sp21) :=
  propLogic65 _ _ _ Shared03.fact184 Shared00.fact945 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact719 : SecondCountableTopology (sp21) :=
  propLogic65 _ _ _ Shared03.fact194 Shared00.fact951 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact720 : ¬(BaireSpace (sp21)) :=
  propLogic61 _ _ _ Shared00.fact927 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact721 : T0Space (sp21) :=
  propLogic65 _ _ _ Shared03.fact197 Shared00.fact957 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp53)))
private theorem fact722 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic35 _ _ fact698 («conditional_rule.open-extension-t-d» (X := (sp21)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition723 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1519 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1519
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition724 : Nonempty (sp21) := by
  have h1520 : Nonempty TopologyByExample.KhalimskyLine := condition723
  let : Nonempty TopologyByExample.KhalimskyLine := h1520
  have h1518 : Nonempty (sp21) := inferInstance
  exact h1518
private theorem fact725 : ¬(T1Space (sp8)) :=
  have _h1521 : Nonempty (sp21) := condition724
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp21)))
private theorem fact726 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h1524 : Nonempty (sp21) := condition724
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp21)))
private theorem fact727 : ¬(T2Space (sp8)) :=
  have _h1527 : Nonempty (sp21) := condition724
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp21)))
private theorem fact728 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic35 _ _ fact702 («conditional_rule.open-extension-d-space» (X := (sp21)))
private theorem fact729 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic35 _ _ fact703 («conditional_rule.open-extension-well-filtered» (X := (sp21)))
private theorem fact730 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic35 _ _ fact704 («conditional_rule.open-extension-sober» (X := (sp21)))
private theorem fact731 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic35 _ _ fact705 («conditional_rule.open-extension-alexandrov» (X := (sp21)))
private theorem fact732 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic36 _ _ fact706 («conditional_rule.open-extension-scott» (X := (sp21)))
private theorem fact733 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic35 _ _ fact707 («conditional_rule.open-extension-b-space» (X := (sp21)))
private theorem fact734 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic35 _ _ fact708 («conditional_rule.open-extension-c-space» (X := (sp21)))
private theorem fact735 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic36 _ _ fact709 («conditional_rule.open-extension-core-compact» (X := (sp21)))
private theorem fact736 : CompactSpace (sp8) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp21)))
private theorem fact737 : LocallyCompactSpace (sp8) :=
  propLogic36 _ _ fact711 («conditional_rule.open-extension-locally-compact» (X := (sp21)))
private theorem fact738 : PrespectralSpace (sp8) :=
  propLogic36 _ _ fact712 («conditional_rule.open-extension-compact-open-basis» (X := (sp21)))
private theorem fact739 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic36 _ _ fact713 («conditional_rule.open-extension-coherent» (X := (sp21)))
private theorem fact740 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic35 _ _ fact714 («conditional_rule.open-extension-noetherian» (X := (sp21)))
private theorem fact741 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h1556 : Nonempty (sp21) := condition724
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp21)))
private theorem fact742 : ¬(Finite (sp8)) :=
  propLogic35 _ _ fact716 («conditional_rule.open-extension-finite» (X := (sp21)))
private theorem fact743 : Countable (sp8) :=
  propLogic36 _ _ fact717 («conditional_rule.open-extension-countable» (X := (sp21)))
private theorem fact744 : FirstCountableTopology (sp8) :=
  propLogic36 _ _ fact718 («conditional_rule.open-extension-first-countable» (X := (sp21)))
private theorem fact745 : SecondCountableTopology (sp8) :=
  propLogic36 _ _ fact719 («conditional_rule.open-extension-second-countable» (X := (sp21)))
private theorem fact746 : ¬(BaireSpace (sp8)) :=
  propLogic35 _ _ fact720 («conditional_rule.open-extension-baire» (X := (sp21)))
private theorem fact747 : T0Space (sp8) :=
  propLogic36 _ _ fact721 («conditional_rule.open-extension-t0» (X := (sp21)))
private theorem fact748 : TopologicalSpace.NoetherianSpace (sp53) :=
  propLogic42 _ _ _ Shared03.fact394 Shared03.fact511 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact749 : ¬(Finite (sp53)) :=
  propLogic41 _ _ _ Shared02.fact182 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact750 : TopologyByExample.TDSpace (sp43) :=
  propLogic65 _ _ _ Shared02.fact1013 Shared00.fact614 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact751 : T1Space (sp43) :=
  propLogic65 _ _ _ Shared02.fact1017 Shared00.fact616 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact752 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic61 _ _ _ Shared00.fact608 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact753 : ¬(T2Space (sp43)) :=
  propLogic61 _ _ _ Shared00.fact617 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact754 : TopologyByExample.DSpace (sp43) :=
  propLogic65 _ _ _ Shared02.fact1009 Shared00.fact605 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact755 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic61 _ _ _ Shared00.fact618 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact756 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic61 _ _ _ Shared00.fact613 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact757 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic61 _ _ _ Shared00.fact594 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact758 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic61 _ _ _ Shared00.fact611 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact759 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic61 _ _ _ Shared00.fact595 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact760 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic61 _ _ _ Shared00.fact599 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact761 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic65 _ _ _ fact35 Shared00.fact603 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact762 : CompactSpace (sp43) :=
  propLogic65 _ _ _ Shared02.fact1001 Shared00.fact601 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact763 : LocallyCompactSpace (sp43) :=
  propLogic65 _ _ _ fact38 Shared00.fact609 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact764 : ¬(PrespectralSpace (sp43)) :=
  propLogic58 _ _ _ fact41 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact765 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic61 _ _ _ Shared00.fact600 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact766 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic61 _ _ _ Shared00.fact610 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact767 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic61 _ _ _ Shared00.fact619 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact768 : ¬(Finite (sp43)) :=
  propLogic61 _ _ _ Shared00.fact606 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact769 : ¬(Countable (sp43)) :=
  propLogic61 _ _ _ Shared00.fact604 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact770 : ¬(FirstCountableTopology (sp43)) :=
  propLogic61 _ _ _ Shared00.fact607 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact771 : ¬(SecondCountableTopology (sp43)) :=
  propLogic61 _ _ _ Shared00.fact612 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact772 : BaireSpace (sp43) :=
  propLogic65 _ _ _ Shared02.fact997 Shared00.fact598 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact773 : T0Space (sp43) :=
  propLogic65 _ _ _ Shared02.fact1016 Shared00.fact615 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact774 : TopologyByExample.TDSpace (sp13) :=
  propLogic67 _ _ _ Shared02.fact963 Shared02.fact390 («conditional_rule.sum-t-d» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact775 : ¬(T1Space (sp13)) :=
  propLogic69 _ _ _ Shared02.fact392 («conditional_rule.sum-t1» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact776 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic69 _ _ _ Shared02.fact383 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact777 : ¬(T2Space (sp13)) :=
  propLogic69 _ _ _ Shared02.fact394 («conditional_rule.sum-t2» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact778 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic69 _ _ _ Shared02.fact379 («conditional_rule.sum-d-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact779 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic69 _ _ _ Shared02.fact395 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact780 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic69 _ _ _ Shared02.fact388 («conditional_rule.sum-sober» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact781 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic69 _ _ _ Shared02.fact367 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact782 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic69 _ _ _ Shared02.fact386 («conditional_rule.sum-scott» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact783 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic69 _ _ _ Shared02.fact368 («conditional_rule.sum-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact784 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic69 _ _ _ Shared02.fact372 («conditional_rule.sum-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact785 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic67 _ _ _ Shared02.fact977 Shared02.fact377 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact786 : ¬(CompactSpace (sp13)) :=
  propLogic66 _ _ _ Shared02.fact970 («conditional_rule.sum-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact787 : LocallyCompactSpace (sp13) :=
  propLogic67 _ _ _ Shared02.fact975 Shared02.fact384 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact788 : PrespectralSpace (sp13) :=
  propLogic67 _ _ _ Shared02.fact976 Shared02.fact376 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact789 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic69 _ _ _ Shared02.fact373 («conditional_rule.sum-coherent» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact790 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic69 _ _ _ Shared02.fact385 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact791 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic69 _ _ _ Shared02.fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact792 : ¬(Finite (sp13)) :=
  propLogic69 _ _ _ Shared02.fact380 («conditional_rule.sum-finite» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact793 : ¬(Countable (sp13)) :=
  propLogic69 _ _ _ Shared02.fact378 («conditional_rule.sum-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact794 : ¬(FirstCountableTopology (sp13)) :=
  propLogic66 _ _ _ Shared02.fact958 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact795 : ¬(SecondCountableTopology (sp13)) :=
  propLogic69 _ _ _ Shared02.fact387 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact796 : BaireSpace (sp13) :=
  propLogic67 _ _ _ Shared02.fact967 Shared02.fact371 («conditional_rule.sum-baire» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact797 : T0Space (sp13) :=
  propLogic67 _ _ _ Shared02.fact985 Shared02.fact391 («conditional_rule.sum-t0» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact798 : TopologyByExample.TDSpace (sp47) :=
  propLogic59 _ _ _ Shared02.fact963 Shared03.fact488 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition799 : Nonempty TopologyByExample.ThomasPlank := by
  have h1673 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  exact h1673
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition800 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1675 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1675
private theorem fact801 : ¬(T1Space (sp47)) :=
  have _h1674 : Nonempty TopologyByExample.ThomasPlank := condition799
  have _h1676 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition800
  propLogic61 _ _ _ Shared03.fact573 («conditional_rule.product-t1» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact802 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h1679 : Nonempty TopologyByExample.ThomasPlank := condition799
  have _h1680 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition800
  propLogic60 _ _ _ Shared02.fact207 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact803 : ¬(T2Space (sp47)) :=
  have _h1683 : Nonempty TopologyByExample.ThomasPlank := condition799
  have _h1684 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition800
  propLogic61 _ _ _ Shared02.fact214 («conditional_rule.product-t2» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact804 : TopologyByExample.DSpace (sp47) :=
  propLogic59 _ _ _ Shared02.fact981 Shared03.fact442 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact805 : TopologyByExample.SoberSpace (sp47) :=
  propLogic59 _ _ _ Shared02.fact984 Shared03.fact443 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact806 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic2 _ _ fact805 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp47)))
private theorem fact807 : ¬(AlexandrovDiscrete (sp47)) :=
  have _h1693 : Nonempty TopologyByExample.ThomasPlank := condition799
  have _h1694 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition800
  propLogic58 _ _ _ Shared02.fact959 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact808 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  have _h1697 : Nonempty TopologyByExample.ThomasPlank := condition799
  have _h1698 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition800
  propLogic62 _ _ _ _ _ Shared02.fact982 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact809 : ¬(TopologyByExample.BSpace (sp47)) :=
  have _h1701 : Nonempty TopologyByExample.ThomasPlank := condition799
  have _h1702 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition800
  propLogic58 _ _ _ Shared02.fact965 («conditional_rule.product-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact810 : ¬(TopologyByExample.CSpace (sp47)) :=
  have _h1705 : Nonempty TopologyByExample.ThomasPlank := condition799
  have _h1706 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition800
  propLogic58 _ _ _ Shared02.fact964 («conditional_rule.product-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact811 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic59 _ _ _ Shared02.fact977 Shared03.fact461 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact812 : ¬(CompactSpace (sp47)) :=
  have _h1711 : Nonempty TopologyByExample.ThomasPlank := condition799
  have _h1712 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition800
  propLogic58 _ _ _ Shared02.fact970 («conditional_rule.product-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact813 : LocallyCompactSpace (sp47) :=
  propLogic59 _ _ _ Shared02.fact975 Shared03.fact440 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact814 : PrespectralSpace (sp47) :=
  propLogic59 _ _ _ Shared02.fact976 Shared03.fact457 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact815 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  have _h1719 : Nonempty TopologyByExample.ThomasPlank := condition799
  have _h1720 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition800
  propLogic57 _ _ _ _ _ Shared03.fact450 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact816 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  have _h1723 : Nonempty TopologyByExample.ThomasPlank := condition799
  have _h1724 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition800
  propLogic61 _ _ _ Shared03.fact479 («conditional_rule.product-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact817 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1727 : Nonempty TopologyByExample.ThomasPlank := condition799
  have _h1728 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition800
  propLogic61 _ _ _ Shared02.fact217 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact818 : ¬(Finite (sp47)) :=
  have _h1731 : Nonempty TopologyByExample.ThomasPlank := condition799
  have _h1732 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition800
  propLogic61 _ _ _ Shared02.fact205 («conditional_rule.product-finite» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact819 : ¬(Countable (sp47)) :=
  have _h1735 : Nonempty TopologyByExample.ThomasPlank := condition799
  have _h1736 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition800
  propLogic58 _ _ _ Shared02.fact980 («conditional_rule.product-countable» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact820 : ¬(FirstCountableTopology (sp47)) :=
  have _h1739 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition800
  propLogic32 _ _ Shared02.fact958 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact821 : ¬(SecondCountableTopology (sp47)) :=
  have _h1742 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition800
  propLogic32 _ _ Shared02.fact983 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact822 : BaireSpace (sp47) :=
  have _h1745 : Nonempty TopologyByExample.ThomasPlank := condition799
  have _h1746 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition800
  propLogic56 _ _ _ _ _ _ _ Shared02.fact967 Shared03.fact440 Shared03.fact444 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact823 : T0Space (sp47) :=
  propLogic59 _ _ _ Shared02.fact985 Shared03.fact487 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact824 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic61 _ _ _ Shared02.fact428 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact825 : ¬(T1Space (sp34)) :=
  propLogic61 _ _ _ Shared02.fact431 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact826 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic61 _ _ _ Shared02.fact422 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact827 : ¬(T2Space (sp34)) :=
  propLogic61 _ _ _ Shared02.fact432 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact828 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic61 _ _ _ Shared02.fact419 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact829 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic61 _ _ _ Shared02.fact433 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact830 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic61 _ _ _ Shared02.fact426 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact831 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic61 _ _ _ Shared02.fact400 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact832 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic61 _ _ _ Shared02.fact424 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact833 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic61 _ _ _ Shared02.fact403 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact834 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic61 _ _ _ Shared02.fact410 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact835 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic65 _ _ _ fact35 Shared02.fact417 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact836 : CompactSpace (sp34) :=
  propLogic65 _ _ _ Shared02.fact1001 Shared02.fact414 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact837 : LocallyCompactSpace (sp34) :=
  propLogic65 _ _ _ fact38 Shared02.fact423 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact838 : ¬(PrespectralSpace (sp34)) :=
  propLogic58 _ _ _ fact41 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact839 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic65 _ _ _ Shared02.fact1000 Shared02.fact412 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact840 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic58 _ _ _ fact44 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact841 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic61 _ _ _ Shared02.fact434 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact842 : ¬(Finite (sp34)) :=
  propLogic61 _ _ _ Shared02.fact420 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact843 : ¬(Countable (sp34)) :=
  propLogic61 _ _ _ Shared02.fact418 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact844 : ¬(FirstCountableTopology (sp34)) :=
  propLogic61 _ _ _ Shared02.fact421 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact845 : ¬(SecondCountableTopology (sp34)) :=
  propLogic61 _ _ _ Shared02.fact425 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact846 : BaireSpace (sp34) :=
  propLogic65 _ _ _ Shared02.fact997 Shared02.fact409 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact847 : T0Space (sp34) :=
  propLogic65 _ _ _ Shared02.fact1016 Shared02.fact430 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact848 : TopologyByExample.TDSpace (sp24) :=
  propLogic36 _ _ fact53 («conditional_rule.closed-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition849 : Nonempty (Circle × Circle) := by
  have h1803 : Nonempty Circle := condition40
  let : Nonempty Circle := h1803
  have h1804 : Nonempty Circle := condition40
  let : Nonempty Circle := h1804
  have h1802 : Nonempty (Circle × Circle) := inferInstance
  exact h1802
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition850 : Nonempty (sp50) := by
  have h1805 : Nonempty (Circle × Circle) := condition849
  let : Nonempty (Circle × Circle) := h1805
  have h1801 : Nonempty (sp50) := inferInstance
  exact h1801
private theorem fact851 : ¬(T1Space (sp24)) :=
  have _h1806 : Nonempty (sp50) := condition850
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact852 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h1809 : Nonempty (sp50) := condition850
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact853 : ¬(T2Space (sp24)) :=
  have _h1812 : Nonempty (sp50) := condition850
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact854 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic35 _ _ fact57 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact855 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic35 _ _ fact58 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact856 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic35 _ _ fact59 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact857 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic84 _ _ fact60 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact858 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic97 _ _ _ fact61 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact859 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic35 _ _ fact62 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact860 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic35 _ _ fact63 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact861 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic36 _ _ fact64 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact862 : CompactSpace (sp24) :=
  propLogic36 _ _ fact65 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact863 : LocallyCompactSpace (sp24) :=
  propLogic36 _ _ fact66 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact864 : ¬(PrespectralSpace (sp24)) :=
  propLogic35 _ _ fact67 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact865 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic36 _ _ fact68 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact866 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic35 _ _ fact69 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact867 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h1841 : Nonempty (sp50) := condition850
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact868 : ¬(Finite (sp24)) :=
  propLogic35 _ _ fact71 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact869 : ¬(Countable (sp24)) :=
  propLogic35 _ _ fact72 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact870 : ¬(FirstCountableTopology (sp24)) :=
  propLogic35 _ _ fact73 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact871 : ¬(SecondCountableTopology (sp24)) :=
  propLogic35 _ _ fact74 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact872 : BaireSpace (sp24) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact873 : T0Space (sp24) :=
  propLogic36 _ _ fact76 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact874 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic61 _ _ _ Shared03.fact633 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact875 : ¬(T1Space (sp51)) :=
  propLogic61 _ _ _ Shared03.fact637 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact876 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic61 _ _ _ Shared03.fact625 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact877 : ¬(T2Space (sp51)) :=
  propLogic61 _ _ _ Shared03.fact639 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact878 : TopologyByExample.DSpace (sp51) :=
  propLogic65 _ _ _ Shared02.fact1009 Shared03.fact619 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact879 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic61 _ _ _ Shared03.fact640 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact880 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic61 _ _ _ Shared03.fact631 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact881 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic61 _ _ _ Shared03.fact585 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact882 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic61 _ _ _ Shared03.fact629 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact883 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic61 _ _ _ Shared03.fact592 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact884 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic61 _ _ _ Shared03.fact600 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact885 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic65 _ _ _ fact35 Shared03.fact612 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact886 : CompactSpace (sp51) :=
  propLogic65 _ _ _ Shared02.fact1001 Shared03.fact606 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact887 : LocallyCompactSpace (sp51) :=
  propLogic65 _ _ _ fact38 Shared03.fact626 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact888 : ¬(PrespectralSpace (sp51)) :=
  propLogic58 _ _ _ fact41 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact889 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic65 _ _ _ Shared02.fact1000 Shared03.fact603 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact890 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic58 _ _ _ fact44 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact891 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic61 _ _ _ Shared03.fact643 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact892 : ¬(Finite (sp51)) :=
  propLogic61 _ _ _ Shared03.fact622 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact893 : ¬(Countable (sp51)) :=
  propLogic61 _ _ _ Shared03.fact616 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact894 : ¬(FirstCountableTopology (sp51)) :=
  propLogic61 _ _ _ Shared03.fact623 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact895 : ¬(SecondCountableTopology (sp51)) :=
  propLogic61 _ _ _ Shared03.fact630 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact896 : BaireSpace (sp51) :=
  propLogic65 _ _ _ Shared02.fact997 Shared03.fact599 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact897 : T0Space (sp51) :=
  propLogic65 _ _ _ Shared02.fact1016 Shared03.fact635 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact898 : TopologyByExample.TDSpace (sp68) :=
  propLogic42 _ _ _ Shared02.fact1013 Shared03.fact627 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact899 : T1Space (sp68) :=
  propLogic42 _ _ _ Shared02.fact1017 Shared03.fact586 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact900 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic40 _ _ _ Shared03.fact624 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact901 : ¬(T2Space (sp68)) :=
  propLogic40 _ _ _ Shared03.fact638 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact902 : TopologyByExample.DSpace (sp68) :=
  propLogic42 _ _ _ Shared02.fact1009 Shared03.fact587 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact903 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic40 _ _ _ Shared03.fact588 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact904 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic40 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact905 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic40 _ _ _ Shared03.fact582 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact906 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic40 _ _ _ Shared03.fact628 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact907 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic40 _ _ _ Shared03.fact591 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact908 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic40 _ _ _ Shared03.fact590 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact909 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic42 _ _ _ fact35 Shared03.fact610 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact910 : CompactSpace (sp68) :=
  propLogic42 _ _ _ Shared02.fact1001 Shared03.fact604 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact911 : LocallyCompactSpace (sp68) :=
  propLogic42 _ _ _ fact38 Shared03.fact609 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact912 : ¬(PrespectralSpace (sp68)) :=
  propLogic41 _ _ _ fact41 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact913 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic42 _ _ _ Shared02.fact1000 Shared01.fact288 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact914 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic41 _ _ _ fact44 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact915 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic40 _ _ _ Shared03.fact642 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact916 : ¬(Finite (sp68)) :=
  propLogic40 _ _ _ Shared03.fact621 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact917 : ¬(Countable (sp68)) :=
  propLogic40 _ _ _ Shared03.fact615 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact918 : ¬(FirstCountableTopology (sp68)) :=
  propLogic40 _ _ _ Shared03.fact581 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact919 : ¬(SecondCountableTopology (sp68)) :=
  propLogic40 _ _ _ Shared03.fact620 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact920 : BaireSpace (sp68) :=
  propLogic42 _ _ _ Shared02.fact997 Shared03.fact593 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact921 : T0Space (sp68) :=
  propLogic42 _ _ _ Shared02.fact1016 Shared03.fact634 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact922 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic40 _ _ _ Shared03.fact632 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact923 : ¬(T1Space (sp66)) :=
  propLogic40 _ _ _ Shared03.fact636 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact924 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic40 _ _ _ Shared03.fact864 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact925 : ¬(T2Space (sp66)) :=
  propLogic40 _ _ _ Shared03.fact870 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact926 : TopologyByExample.DSpace (sp66) :=
  propLogic42 _ _ _ Shared02.fact1009 Shared03.fact618 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact927 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic42 _ _ _ Shared02.fact1018 Shared03.fact598 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact928 : TopologyByExample.SoberSpace (sp66) :=
  propLogic42 _ _ _ Shared02.fact1011 Shared03.fact597 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact929 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic40 _ _ _ Shared02.fact398 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact930 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic40 _ _ _ Shared02.fact587 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact931 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic40 _ _ _ Shared02.fact402 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact932 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic40 _ _ _ Shared02.fact401 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact933 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic42 _ _ _ fact35 Shared03.fact611 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact934 : CompactSpace (sp66) :=
  propLogic42 _ _ _ Shared02.fact1001 Shared03.fact605 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact935 : LocallyCompactSpace (sp66) :=
  propLogic42 _ _ _ fact38 Shared03.fact596 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact936 : ¬(PrespectralSpace (sp66)) :=
  propLogic41 _ _ _ fact41 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact937 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic42 _ _ _ Shared02.fact1000 Shared00.fact779 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact938 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic41 _ _ _ fact44 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact939 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic40 _ _ _ Shared00.fact797 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact940 : ¬(Finite (sp66)) :=
  propLogic40 _ _ _ Shared03.fact863 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact941 : ¬(Countable (sp66)) :=
  propLogic40 _ _ _ Shared03.fact860 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact942 : ¬(FirstCountableTopology (sp66)) :=
  propLogic40 _ _ _ Shared02.fact397 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact943 : ¬(SecondCountableTopology (sp66)) :=
  propLogic40 _ _ _ Shared02.fact502 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact944 : BaireSpace (sp66) :=
  propLogic42 _ _ _ Shared02.fact997 Shared00.fact777 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact945 : T0Space (sp66) :=
  propLogic42 _ _ _ Shared02.fact1016 Shared03.fact617 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact946 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic35 _ _ fact125 («conditional_rule.closed-extension-t-d» (X := (sp23)))
private theorem fact947 : ¬(T1Space (sp6)) :=
  have _h2002 : Nonempty (sp23) := condition203
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact948 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2005 : Nonempty (sp23) := condition203
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact949 : ¬(T2Space (sp6)) :=
  have _h2008 : Nonempty (sp23) := condition203
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact950 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic35 _ _ fact129 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact951 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic35 _ _ fact130 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact952 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic35 _ _ fact131 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact953 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic84 _ _ fact132 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact954 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic97 _ _ _ fact133 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact955 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic35 _ _ fact134 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact956 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic35 _ _ fact135 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact957 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic35 _ _ fact136 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact958 : ¬(CompactSpace (sp6)) :=
  propLogic35 _ _ fact137 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact959 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic35 _ _ fact138 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact960 : ¬(PrespectralSpace (sp6)) :=
  propLogic35 _ _ fact139 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact961 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic35 _ _ fact140 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact962 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic35 _ _ fact141 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact963 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2037 : Nonempty (sp23) := condition203
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact964 : ¬(Finite (sp6)) :=
  propLogic35 _ _ fact143 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact965 : Countable (sp6) :=
  propLogic36 _ _ fact144 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact966 : ¬(FirstCountableTopology (sp6)) :=
  propLogic35 _ _ fact145 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact967 : ¬(SecondCountableTopology (sp6)) :=
  propLogic35 _ _ fact146 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact968 : BaireSpace (sp6) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact969 : T0Space (sp6) :=
  propLogic36 _ _ fact148 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact970 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic35 _ _ fact151 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact971 : ¬(T1Space (sp28)) :=
  have _h2054 : Nonempty (sp55) := condition228
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp55)))
private theorem fact972 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2057 : Nonempty (sp55) := condition228
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp55)))
private theorem fact973 : ¬(T2Space (sp28)) :=
  have _h2060 : Nonempty (sp55) := condition228
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp55)))
private theorem fact974 : TopologyByExample.DSpace (sp28) :=
  propLogic36 _ _ fact155 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact975 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic35 _ _ fact156 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact976 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic35 _ _ fact157 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact977 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic84 _ _ fact158 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact978 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic97 _ _ _ fact159 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact979 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic35 _ _ fact160 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact980 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic35 _ _ fact161 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact981 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic35 _ _ fact162 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact982 : ¬(CompactSpace (sp28)) :=
  propLogic35 _ _ fact163 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact983 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic35 _ _ fact164 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact984 : ¬(PrespectralSpace (sp28)) :=
  propLogic35 _ _ fact165 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact985 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic35 _ _ fact166 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact986 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic35 _ _ fact167 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact987 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2089 : Nonempty (sp55) := condition228
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact988 : ¬(Finite (sp28)) :=
  propLogic35 _ _ fact169 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact989 : Countable (sp28) :=
  propLogic36 _ _ fact170 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact990 : ¬(FirstCountableTopology (sp28)) :=
  propLogic35 _ _ fact171 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact991 : ¬(SecondCountableTopology (sp28)) :=
  propLogic35 _ _ fact172 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact992 : BaireSpace (sp28) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact993 : T0Space (sp28) :=
  propLogic36 _ _ fact174 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact994 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic31 _ _ fact202 («conditional_rule.closed-extension-t-d» (X := (sp9)))
private theorem fact995 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic31 _ _ fact207 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact996 : ¬(T1Space (sp0)) :=
  propLogic3 _ _ fact995 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp0)))
private theorem fact997 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic31 _ _ fact218 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact998 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic3 _ _ fact997 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact999 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp9)))
private theorem fact1000 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  have _h2118 : Nonempty (sp23) := condition203
  propLogic37 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp23)))
private theorem fact1001 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic32 _ _ fact1000 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp9)))
private theorem fact1002 : ¬(T2Space (sp0)) :=
  propLogic20 _ _ _ fact999 fact1001 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1003 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic31 _ _ fact208 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact1004 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic31 _ _ fact209 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact1005 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic32 _ _ fact210 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact1006 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic98 _ _ _ fact211 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact1007 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic31 _ _ fact212 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact1008 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic31 _ _ fact213 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact1009 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic31 _ _ fact214 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact1010 : CompactSpace (sp0) :=
  propLogic30 _ _ fact215 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact1011 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic31 _ _ fact216 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact1012 : ¬(PrespectralSpace (sp0)) :=
  propLogic31 _ _ fact217 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact1013 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic31 _ _ fact219 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact1014 : LocallyPathConnectedSpace (sp0) :=
  propLogic26 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp9)))
private theorem fact1015 : LocallyConnectedSpace (sp0) :=
  propLogic1 _ _ fact1014 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp0)))
private theorem fact1016 : CountablyCompactSpace (sp9) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := (sp23)))
private theorem fact1017 : CountablyCompactSpace (sp0) :=
  propLogic30 _ _ fact1016 («conditional_rule.closed-extension-countably-compact» (X := (sp9)))
private theorem fact1018 : ¬(FirstCountableTopology (sp0)) :=
  propLogic31 _ _ fact223 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact1019 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic16 _ _ _ fact1017 fact1018 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp0)))
private theorem fact1020 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic16 _ _ _ fact1015 fact1019 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp0)))
private theorem fact1021 : ¬(Finite (sp0)) :=
  propLogic31 _ _ fact221 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact1022 : Countable (sp0) :=
  propLogic30 _ _ fact222 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact1023 : ¬(SecondCountableTopology (sp0)) :=
  propLogic31 _ _ fact224 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact1024 : BaireSpace (sp0) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact1025 : T0Space (sp0) :=
  propLogic30 _ _ fact226 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact1026 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic31 _ _ fact227 («conditional_rule.closed-extension-t-d» (X := (sp32)))
private theorem fact1027 : ¬(T1Space (sp10)) :=
  propLogic3 _ _ fact1026 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp10)))
private theorem fact1028 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic31 _ _ fact243 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1029 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic3 _ _ fact1028 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp10)))
private theorem fact1030 : TopologyByExample.PathPreconnectedSpace (sp10) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp32)))
private theorem fact1031 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp32)) :=
  have _h2181 : Nonempty (sp55) := condition228
  propLogic37 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp55)))
private theorem fact1032 : ¬(TopologyByExample.ArcConnectedSpace (sp10)) :=
  propLogic32 _ _ fact1031 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp32)))
private theorem fact1033 : ¬(T2Space (sp10)) :=
  propLogic20 _ _ _ fact1030 fact1032 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp10)))
private theorem fact1034 : TopologyByExample.DSpace (sp10) :=
  propLogic30 _ _ fact232 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1035 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic31 _ _ fact233 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1036 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic31 _ _ fact234 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1037 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic32 _ _ fact235 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1038 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic98 _ _ _ fact236 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1039 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic31 _ _ fact237 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1040 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic31 _ _ fact238 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1041 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic31 _ _ fact239 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1042 : CompactSpace (sp10) :=
  propLogic30 _ _ fact240 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1043 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic31 _ _ fact241 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1044 : ¬(PrespectralSpace (sp10)) :=
  propLogic31 _ _ fact242 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1045 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic31 _ _ fact244 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1046 : LocallyPathConnectedSpace (sp10) :=
  propLogic26 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp32)))
private theorem fact1047 : LocallyConnectedSpace (sp10) :=
  propLogic1 _ _ fact1046 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp10)))
private theorem fact1048 : CountablyCompactSpace (sp32) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := (sp55)))
private theorem fact1049 : CountablyCompactSpace (sp10) :=
  propLogic30 _ _ fact1048 («conditional_rule.closed-extension-countably-compact» (X := (sp32)))
private theorem fact1050 : ¬(FirstCountableTopology (sp10)) :=
  propLogic31 _ _ fact248 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1051 : ¬(PerfectlyNormalSpace (sp10)) :=
  propLogic16 _ _ _ fact1049 fact1050 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp10)))
private theorem fact1052 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic16 _ _ _ fact1047 fact1051 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp10)))
private theorem fact1053 : ¬(Finite (sp10)) :=
  propLogic31 _ _ fact246 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1054 : Countable (sp10) :=
  propLogic30 _ _ fact247 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1055 : ¬(SecondCountableTopology (sp10)) :=
  propLogic31 _ _ fact249 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1056 : BaireSpace (sp10) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1057 : T0Space (sp10) :=
  propLogic30 _ _ fact251 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1058 : TopologyByExample.TDSpace (sp20) :=
  propLogic65 _ _ _ Shared02.fact1013 Shared02.fact390 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1059 : ¬(T1Space (sp20)) :=
  propLogic61 _ _ _ Shared02.fact392 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1060 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic61 _ _ _ Shared02.fact383 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1061 : ¬(T2Space (sp20)) :=
  propLogic61 _ _ _ Shared02.fact394 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1062 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic61 _ _ _ Shared02.fact379 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1063 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic61 _ _ _ Shared02.fact395 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1064 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic61 _ _ _ Shared02.fact388 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1065 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic61 _ _ _ Shared02.fact367 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1066 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic61 _ _ _ Shared02.fact386 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1067 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic61 _ _ _ Shared02.fact368 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1068 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic61 _ _ _ Shared02.fact372 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1069 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic65 _ _ _ fact35 Shared02.fact377 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1070 : CompactSpace (sp20) :=
  propLogic65 _ _ _ Shared02.fact1001 Shared02.fact375 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1071 : LocallyCompactSpace (sp20) :=
  propLogic65 _ _ _ fact38 Shared02.fact384 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1072 : ¬(PrespectralSpace (sp20)) :=
  propLogic58 _ _ _ fact41 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1073 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic61 _ _ _ Shared02.fact373 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1074 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic61 _ _ _ Shared02.fact385 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1075 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic61 _ _ _ Shared02.fact396 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1076 : ¬(Finite (sp20)) :=
  propLogic61 _ _ _ Shared02.fact380 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1077 : ¬(Countable (sp20)) :=
  propLogic61 _ _ _ Shared02.fact378 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1078 : FirstCountableTopology (sp20) :=
  propLogic65 _ _ _ fact364 Shared02.fact381 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1079 : ¬(SecondCountableTopology (sp20)) :=
  propLogic61 _ _ _ Shared02.fact387 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1080 : BaireSpace (sp20) :=
  propLogic65 _ _ _ Shared02.fact997 Shared02.fact371 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1081 : T0Space (sp20) :=
  propLogic65 _ _ _ Shared02.fact1016 Shared02.fact391 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1082 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact504 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1083 : ¬(T1Space (sp5)) :=
  propLogic69 _ _ _ Shared01.fact986 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1084 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic69 _ _ _ Shared01.fact960 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1085 : ¬(T2Space (sp5)) :=
  propLogic69 _ _ _ Shared01.fact988 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1086 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic69 _ _ _ Shared01.fact951 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1087 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic69 _ _ _ Shared01.fact989 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1088 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic69 _ _ _ Shared01.fact981 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1089 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic66 _ _ _ Shared03.fact505 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1090 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic67 _ _ _ Shared03.fact1094 Shared01.fact973 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1091 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact509 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1092 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact508 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1093 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic67 _ _ _ Shared03.fact523 Shared01.fact946 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1094 : ¬(CompactSpace (sp5)) :=
  propLogic69 _ _ _ Shared01.fact930 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1095 : LocallyCompactSpace (sp5) :=
  propLogic67 _ _ _ Shared03.fact513 Shared01.fact962 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1096 : PrespectralSpace (sp5) :=
  propLogic67 _ _ _ Shared03.fact512 Shared01.fact940 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1097 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic69 _ _ _ Shared01.fact926 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1098 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic69 _ _ _ Shared01.fact965 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1099 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic69 _ _ _ Shared01.fact992 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1100 : ¬(Finite (sp5)) :=
  propLogic69 _ _ _ Shared01.fact953 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1101 : ¬(Countable (sp5)) :=
  propLogic69 _ _ _ Shared01.fact949 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1102 : FirstCountableTopology (sp5) :=
  propLogic67 _ _ _ Shared03.fact527 Shared01.fact958 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1103 : ¬(SecondCountableTopology (sp5)) :=
  propLogic69 _ _ _ Shared01.fact977 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1104 : BaireSpace (sp5) :=
  propLogic67 _ _ _ Shared03.fact1102 Shared01.fact924 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1105 : T0Space (sp5) :=
  propLogic67 _ _ _ Shared03.fact503 Shared01.fact984 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1106 : ¬(T1Space (sp35)) :=
  propLogic69 _ _ _ Shared00.fact732 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1107 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic69 _ _ _ Shared00.fact716 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1108 : ¬(T2Space (sp35)) :=
  propLogic69 _ _ _ Shared00.fact734 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1109 : TopologyByExample.DSpace (sp35) :=
  propLogic67 _ _ _ Shared00.fact1026 Shared01.fact971 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1110 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic67 _ _ _ Shared03.fact515 Shared00.fact735 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1111 : TopologyByExample.SoberSpace (sp35) :=
  propLogic67 _ _ _ Shared03.fact514 Shared00.fact725 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1112 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic69 _ _ _ Shared00.fact739 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1113 : ¬(Finite (sp35)) :=
  propLogic69 _ _ _ Shared00.fact711 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1114 : BaireSpace (sp35) :=
  propLogic67 _ _ _ Shared03.fact1102 Shared01.fact923 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1115 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic61 _ _ _ Shared00.fact540 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1116 : ¬(T1Space (sp31)) :=
  propLogic61 _ _ _ Shared00.fact543 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1117 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic61 _ _ _ Shared00.fact533 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1118 : ¬(T2Space (sp31)) :=
  propLogic61 _ _ _ Shared00.fact545 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1119 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic61 _ _ _ Shared00.fact522 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1120 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic61 _ _ _ Shared00.fact546 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1121 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic61 _ _ _ Shared00.fact539 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1122 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic61 _ _ _ Shared00.fact497 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1123 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic61 _ _ _ Shared00.fact535 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1124 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic58 _ _ _ fact351 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1125 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic58 _ _ _ fact353 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1126 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic65 _ _ _ fact35 Shared00.fact517 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1127 : CompactSpace (sp31) :=
  propLogic65 _ _ _ Shared02.fact1001 Shared00.fact512 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1128 : LocallyCompactSpace (sp31) :=
  propLogic65 _ _ _ fact38 Shared00.fact534 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1129 : ¬(PrespectralSpace (sp31)) :=
  propLogic58 _ _ _ fact41 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1130 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic65 _ _ _ Shared02.fact1000 Shared00.fact510 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1131 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic58 _ _ _ fact44 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1132 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic61 _ _ _ Shared00.fact553 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1133 : ¬(Finite (sp31)) :=
  propLogic61 _ _ _ Shared00.fact525 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1134 : ¬(Countable (sp31)) :=
  propLogic61 _ _ _ Shared00.fact520 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1135 : FirstCountableTopology (sp31) :=
  propLogic65 _ _ _ fact364 Shared00.fact529 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1136 : ¬(SecondCountableTopology (sp31)) :=
  propLogic61 _ _ _ Shared00.fact537 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1137 : BaireSpace (sp31) :=
  propLogic65 _ _ _ Shared02.fact997 Shared00.fact505 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1138 : T0Space (sp31) :=
  propLogic65 _ _ _ Shared02.fact1016 Shared00.fact541 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1139 : TopologyByExample.TDSpace (sp58) :=
  propLogic42 _ _ _ Shared02.fact1013 Shared03.fact486 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1140 : ¬(T1Space (sp58)) :=
  propLogic40 _ _ _ Shared03.fact491 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1141 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic40 _ _ _ Shared03.fact476 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1142 : ¬(T2Space (sp58)) :=
  propLogic40 _ _ _ Shared03.fact493 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1143 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic40 _ _ _ Shared03.fact466 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1144 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic40 _ _ _ Shared03.fact475 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1145 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic40 _ _ _ Shared03.fact484 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1146 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic41 _ _ _ fact348 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1147 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic40 _ _ _ Shared03.fact468 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1148 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic41 _ _ _ fact351 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1149 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic41 _ _ _ fact353 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1150 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic42 _ _ _ fact35 Shared03.fact460 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1151 : CompactSpace (sp58) :=
  propLogic42 _ _ _ Shared02.fact1001 Shared03.fact452 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1152 : LocallyCompactSpace (sp58) :=
  propLogic42 _ _ _ fact38 Shared03.fact459 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1153 : ¬(PrespectralSpace (sp58)) :=
  propLogic41 _ _ _ fact41 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1154 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic42 _ _ _ Shared02.fact1000 Shared02.fact47 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1155 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic41 _ _ _ fact44 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1156 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic40 _ _ _ Shared03.fact501 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1157 : ¬(Finite (sp58)) :=
  propLogic40 _ _ _ Shared03.fact469 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1158 : ¬(Countable (sp58)) :=
  propLogic40 _ _ _ Shared03.fact464 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1159 : FirstCountableTopology (sp58) :=
  propLogic42 _ _ _ fact364 Shared03.fact471 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1160 : ¬(SecondCountableTopology (sp58)) :=
  propLogic40 _ _ _ Shared03.fact482 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1161 : BaireSpace (sp58) :=
  propLogic42 _ _ _ Shared02.fact997 Shared03.fact439 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1162 : T0Space (sp58) :=
  propLogic42 _ _ _ Shared02.fact1016 Shared03.fact474 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1163 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic69 _ _ _ Shared03.fact1117 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1164 : ¬(T1Space (sp27)) :=
  propLogic69 _ _ _ Shared03.fact1119 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1165 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic69 _ _ _ Shared03.fact1112 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1166 : ¬(T2Space (sp27)) :=
  propLogic69 _ _ _ Shared03.fact1120 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1167 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic69 _ _ _ Shared03.fact1109 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1168 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic69 _ _ _ Shared03.fact1121 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1169 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic69 _ _ _ Shared03.fact1116 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1170 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic69 _ _ _ Shared03.fact1100 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1171 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic67 _ _ _ Shared03.fact84 Shared03.fact1114 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1172 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic69 _ _ _ Shared03.fact1101 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1173 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic69 _ _ _ Shared03.fact1104 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1174 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic67 _ _ _ Shared03.fact77 Shared03.fact1108 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1175 : ¬(CompactSpace (sp27)) :=
  propLogic66 _ _ _ Shared03.fact72 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1176 : LocallyCompactSpace (sp27) :=
  propLogic67 _ _ _ Shared03.fact76 Shared03.fact1113 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1177 : PrespectralSpace (sp27) :=
  propLogic67 _ _ _ Shared03.fact73 Shared03.fact1107 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1178 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic67 _ _ _ Shared03.fact70 Shared03.fact1105 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1179 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic66 _ _ _ Shared03.fact82 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1180 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic69 _ _ _ Shared03.fact1122 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1181 : ¬(Finite (sp27)) :=
  propLogic66 _ _ _ Shared03.fact71 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1182 : ¬(Countable (sp27)) :=
  propLogic66 _ _ _ Shared03.fact78 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1183 : FirstCountableTopology (sp27) :=
  propLogic67 _ _ _ Shared03.fact81 Shared03.fact1111 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1184 : ¬(SecondCountableTopology (sp27)) :=
  propLogic66 _ _ _ Shared03.fact85 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1185 : BaireSpace (sp27) :=
  propLogic67 _ _ _ Shared03.fact65 Shared03.fact1103 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1186 : T0Space (sp27) :=
  propLogic67 _ _ _ Shared03.fact87 Shared03.fact1118 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1187 : TopologyByExample.DSpace (sp59) :=
  propLogic65 _ _ _ Shared03.fact80 Shared00.fact1026 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1188 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic65 _ _ _ Shared03.fact89 Shared03.fact515 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1189 : TopologyByExample.SoberSpace (sp59) :=
  propLogic65 _ _ _ Shared03.fact86 Shared03.fact514 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1190 : PrespectralSpace (sp59) :=
  propLogic65 _ _ _ Shared03.fact73 Shared03.fact512 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1191 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic65 _ _ _ Shared03.fact70 Shared03.fact1086 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1192 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h2503 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2504 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2503
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2504
  have h2502 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2503
    let h_nonempty := h2504
    exact (inferInstance))
  exact h2502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1193 : Nonempty TopologyByExample.TwoChainsTopScottSpace := by
  have h2506 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  exact h2506
private theorem fact1194 : ¬(T1Space (sp37)) :=
  have _h2505 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1192
  have _h2507 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1193
  propLogic41 _ _ _ Shared03.fact491 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1195 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h2510 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1192
  have _h2511 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1193
  propLogic50 _ _ _ Shared03.fact476 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1196 : ¬(T2Space (sp37)) :=
  have _h2514 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1192
  have _h2515 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1193
  propLogic41 _ _ _ Shared03.fact493 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1197 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h2518 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1192
  have _h2519 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1193
  propLogic41 _ _ _ Shared03.fact501 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1198 : ¬(Finite (sp37)) :=
  have _h2522 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1192
  have _h2523 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1193
  propLogic41 _ _ _ Shared03.fact469 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1199 : ¬(Countable (sp37)) :=
  have _h2526 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1192
  have _h2527 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1193
  propLogic41 _ _ _ Shared03.fact464 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1200 : ¬(SecondCountableTopology (sp37)) :=
  have _h2530 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1193
  propLogic32 _ _ Shared03.fact482 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1201 : TopologyByExample.TDSpace (sp17) :=
  propLogic36 _ _ fact454 («conditional_rule.closed-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1202 : Nonempty (sp42) := by
  have h2536 : Nonempty (Circle × Circle) := condition849
  let : Nonempty (Circle × Circle) := h2536
  have h2535 : Nonempty (sp42) := inferInstance
  exact h2535
private theorem fact1203 : ¬(T1Space (sp17)) :=
  have _h2537 : Nonempty (sp42) := condition1202
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1204 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2540 : Nonempty (sp42) := condition1202
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1205 : ¬(T2Space (sp17)) :=
  have _h2543 : Nonempty (sp42) := condition1202
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1206 : TopologyByExample.DSpace (sp17) :=
  propLogic36 _ _ fact458 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1207 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic35 _ _ fact459 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1208 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic35 _ _ fact460 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1209 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic84 _ _ fact461 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1210 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic97 _ _ _ fact462 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1211 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic35 _ _ fact463 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1212 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic35 _ _ fact464 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1213 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic36 _ _ fact465 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1214 : CompactSpace (sp17) :=
  propLogic36 _ _ fact466 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1215 : LocallyCompactSpace (sp17) :=
  propLogic36 _ _ fact467 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1216 : ¬(PrespectralSpace (sp17)) :=
  propLogic35 _ _ fact468 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1217 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic35 _ _ fact469 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1218 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic35 _ _ fact470 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1219 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2572 : Nonempty (sp42) := condition1202
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1220 : ¬(Finite (sp17)) :=
  propLogic35 _ _ fact472 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1221 : ¬(Countable (sp17)) :=
  propLogic35 _ _ fact473 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1222 : FirstCountableTopology (sp17) :=
  propLogic36 _ _ fact474 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1223 : SecondCountableTopology (sp17) :=
  propLogic36 _ _ fact475 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1224 : BaireSpace (sp17) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1225 : T0Space (sp17) :=
  propLogic36 _ _ fact477 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1226 : TopologyByExample.TDSpace (sp62) :=
  propLogic42 _ _ _ Shared02.fact1013 Shared03.fact288 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1227 : ¬(T1Space (sp62)) :=
  propLogic40 _ _ _ Shared03.fact289 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1228 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic40 _ _ _ Shared03.fact282 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1229 : ¬(T2Space (sp62)) :=
  propLogic40 _ _ _ Shared03.fact290 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1230 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic40 _ _ _ Shared03.fact279 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1231 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic40 _ _ _ Shared03.fact286 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1232 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic40 _ _ _ Shared03.fact287 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1233 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic41 _ _ _ fact348 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1234 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic41 _ _ _ fact519 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1235 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic41 _ _ _ fact351 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1236 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic41 _ _ _ fact353 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1237 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic42 _ _ _ fact35 Shared03.fact277 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1238 : CompactSpace (sp62) :=
  propLogic42 _ _ _ Shared02.fact1001 Shared03.fact274 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1239 : LocallyCompactSpace (sp62) :=
  propLogic42 _ _ _ fact38 Shared03.fact276 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1240 : ¬(PrespectralSpace (sp62)) :=
  propLogic41 _ _ _ fact41 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1241 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic42 _ _ _ Shared02.fact1000 Shared03.fact273 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1242 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic41 _ _ _ fact44 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1243 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic40 _ _ _ Shared03.fact292 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1244 : ¬(Finite (sp62)) :=
  propLogic40 _ _ _ Shared03.fact280 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1245 : ¬(Countable (sp62)) :=
  propLogic41 _ _ _ Shared02.fact1006 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1246 : FirstCountableTopology (sp62) :=
  propLogic42 _ _ _ fact364 Shared03.fact281 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1247 : SecondCountableTopology (sp62) :=
  propLogic42 _ _ _ fact450 Shared03.fact284 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1248 : BaireSpace (sp62) :=
  propLogic42 _ _ _ Shared02.fact997 Shared03.fact270 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1249 : T0Space (sp62) :=
  propLogic42 _ _ _ Shared02.fact1016 Shared03.fact285 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1250 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic35 _ _ fact536 («conditional_rule.closed-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1251 : Nonempty (sp46) := by
  have h2638 : Nonempty (Circle × Circle) := condition849
  let : Nonempty (Circle × Circle) := h2638
  have h2637 : Nonempty (sp46) := inferInstance
  exact h2637
private theorem fact1252 : ¬(T1Space (sp19)) :=
  have _h2639 : Nonempty (sp46) := condition1251
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact1253 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2642 : Nonempty (sp46) := condition1251
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact1254 : ¬(T2Space (sp19)) :=
  have _h2645 : Nonempty (sp46) := condition1251
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact1255 : TopologyByExample.DSpace (sp19) :=
  propLogic36 _ _ fact540 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1256 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic35 _ _ fact541 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1257 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic35 _ _ fact542 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1258 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic84 _ _ fact543 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1259 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic97 _ _ _ fact544 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1260 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic35 _ _ fact545 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1261 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic35 _ _ fact546 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1262 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic36 _ _ fact547 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1263 : CompactSpace (sp19) :=
  propLogic36 _ _ fact548 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1264 : LocallyCompactSpace (sp19) :=
  propLogic36 _ _ fact549 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1265 : ¬(PrespectralSpace (sp19)) :=
  propLogic35 _ _ fact550 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1266 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic36 _ _ fact551 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1267 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic35 _ _ fact552 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1268 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h2674 : Nonempty (sp46) := condition1251
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1269 : ¬(Finite (sp19)) :=
  propLogic35 _ _ fact554 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1270 : ¬(Countable (sp19)) :=
  propLogic35 _ _ fact555 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1271 : FirstCountableTopology (sp19) :=
  propLogic36 _ _ fact556 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1272 : SecondCountableTopology (sp19) :=
  propLogic36 _ _ fact557 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1273 : BaireSpace (sp19) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1274 : T0Space (sp19) :=
  propLogic36 _ _ fact559 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1275 : TopologyByExample.TDSpace (sp56) :=
  propLogic36 _ _ fact560 («conditional_rule.closed-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1276 : Nonempty (sp67) := by
  have h2692 : Nonempty (Circle × Circle) := condition849
  let : Nonempty (Circle × Circle) := h2692
  have h2691 : Nonempty (sp67) := inferInstance
  exact h2691
private theorem fact1277 : ¬(T1Space (sp56)) :=
  have _h2693 : Nonempty (sp67) := condition1276
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact1278 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2696 : Nonempty (sp67) := condition1276
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact1279 : ¬(T2Space (sp56)) :=
  have _h2699 : Nonempty (sp67) := condition1276
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact1280 : TopologyByExample.DSpace (sp56) :=
  propLogic36 _ _ fact564 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1281 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic35 _ _ fact565 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1282 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic35 _ _ fact566 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1283 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic84 _ _ fact567 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1284 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic97 _ _ _ fact568 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1285 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic35 _ _ fact569 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1286 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic35 _ _ fact570 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1287 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic36 _ _ fact571 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1288 : CompactSpace (sp56) :=
  propLogic36 _ _ fact572 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1289 : LocallyCompactSpace (sp56) :=
  propLogic36 _ _ fact573 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1290 : ¬(PrespectralSpace (sp56)) :=
  propLogic35 _ _ fact574 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1291 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic36 _ _ fact575 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1292 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic35 _ _ fact576 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1293 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2728 : Nonempty (sp67) := condition1276
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1294 : ¬(Finite (sp56)) :=
  propLogic35 _ _ fact578 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1295 : ¬(Countable (sp56)) :=
  propLogic35 _ _ fact579 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1296 : FirstCountableTopology (sp56) :=
  propLogic36 _ _ fact580 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1297 : SecondCountableTopology (sp56) :=
  propLogic36 _ _ fact581 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1298 : BaireSpace (sp56) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1299 : T0Space (sp56) :=
  propLogic36 _ _ fact583 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1300 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic40 _ _ _ Shared03.fact801 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1301 : ¬(T1Space (sp64)) :=
  propLogic40 _ _ _ Shared03.fact853 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1302 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic40 _ _ _ Shared03.fact842 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1303 : ¬(T2Space (sp64)) :=
  propLogic40 _ _ _ Shared03.fact855 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1304 : TopologyByExample.DSpace (sp64) :=
  propLogic42 _ _ _ Shared02.fact1009 Shared03.fact813 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1305 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic42 _ _ _ Shared02.fact1018 Shared03.fact815 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1306 : TopologyByExample.SoberSpace (sp64) :=
  propLogic42 _ _ _ Shared02.fact1011 Shared03.fact814 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1307 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic40 _ _ _ Shared03.fact802 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1308 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic41 _ _ _ fact519 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1309 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic41 _ _ _ fact351 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1310 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic41 _ _ _ fact353 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1311 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic42 _ _ _ fact35 Shared03.fact831 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1312 : CompactSpace (sp64) :=
  propLogic42 _ _ _ Shared02.fact1001 Shared03.fact826 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1313 : LocallyCompactSpace (sp64) :=
  propLogic42 _ _ _ fact38 Shared03.fact812 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1314 : ¬(PrespectralSpace (sp64)) :=
  propLogic41 _ _ _ fact41 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1315 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic42 _ _ _ Shared02.fact1000 Shared03.fact980 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1316 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic41 _ _ _ fact44 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1317 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic40 _ _ _ Shared03.fact1024 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1318 : ¬(Finite (sp64)) :=
  propLogic40 _ _ _ Shared03.fact841 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1319 : ¬(Countable (sp64)) :=
  propLogic41 _ _ _ Shared02.fact1006 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1320 : FirstCountableTopology (sp64) :=
  propLogic42 _ _ _ fact364 Shared03.fact839 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1321 : SecondCountableTopology (sp64) :=
  propLogic42 _ _ _ fact450 Shared03.fact838 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1322 : BaireSpace (sp64) :=
  propLogic42 _ _ _ Shared02.fact997 Shared02.fact835 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1323 : T0Space (sp64) :=
  propLogic42 _ _ _ Shared02.fact1016 Shared03.fact800 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1324 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic61 _ _ _ Shared02.fact727 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1325 : ¬(T1Space (sp25)) :=
  propLogic58 _ _ _ Shared03.fact200 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1326 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic58 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1327 : ¬(T2Space (sp25)) :=
  propLogic58 _ _ _ Shared03.fact201 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1328 : TopologyByExample.DSpace (sp25) :=
  propLogic65 _ _ _ Shared03.fact182 Shared02.fact716 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1329 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic65 _ _ _ Shared03.fact202 Shared02.fact729 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1330 : TopologyByExample.SoberSpace (sp25) :=
  propLogic65 _ _ _ Shared03.fact195 Shared02.fact726 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1331 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic61 _ _ _ Shared02.fact693 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1332 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic61 _ _ _ Shared02.fact723 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1333 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic61 _ _ _ Shared02.fact699 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1334 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic61 _ _ _ Shared02.fact708 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1335 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic65 _ _ _ Shared03.fact180 Shared02.fact713 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1336 : ¬(CompactSpace (sp25)) :=
  propLogic58 _ _ _ Shared03.fact176 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1337 : LocallyCompactSpace (sp25) :=
  propLogic65 _ _ _ Shared03.fact179 Shared02.fact721 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1338 : PrespectralSpace (sp25) :=
  propLogic65 _ _ _ Shared03.fact177 Shared02.fact711 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1339 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic61 _ _ _ Shared02.fact709 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1340 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic58 _ _ _ Shared03.fact189 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1341 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic58 _ _ _ Shared03.fact187 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1342 : ¬(Finite (sp25)) :=
  propLogic58 _ _ _ Shared03.fact183 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1343 : Countable (sp25) :=
  propLogic65 _ _ _ Shared03.fact181 Shared02.fact715 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1344 : FirstCountableTopology (sp25) :=
  propLogic65 _ _ _ Shared03.fact184 Shared02.fact720 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1345 : SecondCountableTopology (sp25) :=
  propLogic65 _ _ _ Shared03.fact194 Shared02.fact724 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1346 : BaireSpace (sp25) :=
  propLogic65 _ _ _ Shared03.fact170 Shared02.fact707 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1347 : T0Space (sp25) :=
  propLogic65 _ _ _ Shared03.fact197 Shared02.fact728 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1348 : TopologyByExample.TDSpace (sp57) :=
  propLogic42 _ _ _ Shared03.fact198 Shared02.fact681 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1349 : ¬(T1Space (sp57)) :=
  propLogic41 _ _ _ Shared03.fact200 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1350 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic41 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1351 : ¬(T2Space (sp57)) :=
  propLogic41 _ _ _ Shared03.fact201 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1352 : TopologyByExample.DSpace (sp57) :=
  propLogic42 _ _ _ Shared03.fact182 Shared02.fact672 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1353 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic42 _ _ _ Shared03.fact202 Shared02.fact1023 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1354 : TopologyByExample.SoberSpace (sp57) :=
  propLogic42 _ _ _ Shared03.fact195 Shared02.fact725 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1355 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic40 _ _ _ Shared02.fact696 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1356 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic40 _ _ _ Shared02.fact722 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1357 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic40 _ _ _ Shared02.fact698 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1358 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic40 _ _ _ Shared02.fact697 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1359 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic42 _ _ _ Shared03.fact180 Shared02.fact665 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1360 : ¬(CompactSpace (sp57)) :=
  propLogic41 _ _ _ Shared03.fact176 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1361 : LocallyCompactSpace (sp57) :=
  propLogic42 _ _ _ Shared03.fact179 Shared02.fact664 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1362 : PrespectralSpace (sp57) :=
  propLogic42 _ _ _ Shared03.fact177 Shared02.fact662 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1363 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic40 _ _ _ Shared02.fact658 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1364 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic41 _ _ _ Shared03.fact189 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1365 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic41 _ _ _ Shared03.fact187 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1366 : ¬(Finite (sp57)) :=
  propLogic41 _ _ _ Shared03.fact183 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1367 : Countable (sp57) :=
  propLogic42 _ _ _ Shared03.fact181 Shared02.fact669 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1368 : FirstCountableTopology (sp57) :=
  propLogic42 _ _ _ Shared03.fact184 Shared02.fact717 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1369 : SecondCountableTopology (sp57) :=
  propLogic42 _ _ _ Shared03.fact194 Shared02.fact667 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1370 : BaireSpace (sp57) :=
  propLogic42 _ _ _ Shared03.fact170 Shared02.fact700 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1371 : T0Space (sp57) :=
  propLogic42 _ _ _ Shared03.fact197 Shared02.fact683 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1372 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact504 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1373 : ¬(T1Space (sp2)) :=
  propLogic69 _ _ _ Shared03.fact1057 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1374 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact1043 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1375 : ¬(T2Space (sp2)) :=
  propLogic69 _ _ _ Shared03.fact1058 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1376 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact1039 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1377 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact1059 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1378 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact1054 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1379 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic66 _ _ _ Shared03.fact505 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1380 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact1094 Shared03.fact1051 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1381 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact509 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1382 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact508 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1383 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact523 Shared03.fact1036 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1384 : ¬(CompactSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact1032 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1385 : LocallyCompactSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact513 Shared03.fact1045 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1386 : PrespectralSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact512 Shared03.fact1034 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1387 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact1030 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1388 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact1047 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1389 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic69 _ _ _ Shared03.fact1060 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1390 : ¬(Finite (sp2)) :=
  propLogic69 _ _ _ Shared03.fact1040 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1391 : Countable (sp2) :=
  propLogic67 _ _ _ fact639 Shared03.fact1038 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1392 : FirstCountableTopology (sp2) :=
  propLogic67 _ _ _ Shared03.fact527 Shared03.fact1042 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1393 : SecondCountableTopology (sp2) :=
  propLogic67 _ _ _ Shared03.fact526 Shared03.fact1053 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1394 : BaireSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact1102 Shared03.fact1028 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1395 : T0Space (sp2) :=
  propLogic67 _ _ _ Shared03.fact503 Shared03.fact1056 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1396 : ¬(T1Space (sp14)) :=
  propLogic69 _ _ _ Shared02.fact564 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1397 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic69 _ _ _ Shared02.fact547 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1398 : ¬(T2Space (sp14)) :=
  propLogic69 _ _ _ Shared02.fact569 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1399 : TopologyByExample.DSpace (sp14) :=
  propLogic67 _ _ _ Shared00.fact1026 Shared03.fact1049 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1400 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic67 _ _ _ Shared03.fact515 Shared02.fact570 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1401 : TopologyByExample.SoberSpace (sp14) :=
  propLogic67 _ _ _ Shared03.fact514 Shared02.fact555 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1402 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic69 _ _ _ Shared02.fact571 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1403 : ¬(Finite (sp14)) :=
  propLogic69 _ _ _ Shared02.fact539 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1404 : BaireSpace (sp14) :=
  propLogic67 _ _ _ Shared03.fact1102 Shared03.fact1027 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1405 : TopologyByExample.TDSpace (sp38) :=
  propLogic36 _ _ fact649 («conditional_rule.closed-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1406 : Nonempty (CofiniteTopology ℕ) := by
  have h2957 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2957
  have h2956 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2957
    exact (inferInstance))
  exact h2956
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1407 : Nonempty (sp63) := by
  have h2958 : Nonempty (CofiniteTopology ℕ) := condition1406
  let : Nonempty (CofiniteTopology ℕ) := h2958
  have h2955 : Nonempty (sp63) := inferInstance
  exact h2955
private theorem fact1408 : ¬(T1Space (sp38)) :=
  have _h2959 : Nonempty (sp63) := condition1407
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1409 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h2962 : Nonempty (sp63) := condition1407
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1410 : ¬(T2Space (sp38)) :=
  have _h2965 : Nonempty (sp63) := condition1407
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1411 : TopologyByExample.DSpace (sp38) :=
  propLogic36 _ _ fact653 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1412 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic35 _ _ fact654 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1413 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic35 _ _ fact655 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1414 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic84 _ _ fact656 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1415 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic97 _ _ _ fact657 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1416 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic35 _ _ fact658 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1417 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic35 _ _ fact659 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1418 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic36 _ _ fact660 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1419 : CompactSpace (sp38) :=
  propLogic36 _ _ fact661 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1420 : LocallyCompactSpace (sp38) :=
  propLogic36 _ _ fact662 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1421 : PrespectralSpace (sp38) :=
  propLogic36 _ _ fact663 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1422 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic35 _ _ fact664 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1423 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic35 _ _ fact665 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1424 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h2994 : Nonempty (sp63) := condition1407
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1425 : ¬(Finite (sp38)) :=
  propLogic35 _ _ fact667 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1426 : Countable (sp38) :=
  propLogic36 _ _ fact668 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1427 : FirstCountableTopology (sp38) :=
  propLogic36 _ _ fact669 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1428 : SecondCountableTopology (sp38) :=
  propLogic36 _ _ fact670 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1429 : BaireSpace (sp38) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1430 : T0Space (sp38) :=
  propLogic36 _ _ fact672 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1431 : TopologyByExample.TDSpace (sp60) :=
  propLogic30 _ _ Shared02.fact681 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1432 : ¬(T1Space (sp60)) :=
  have _h3011 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1433 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h3014 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1434 : ¬(T2Space (sp60)) :=
  have _h3017 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1435 : TopologyByExample.DSpace (sp60) :=
  propLogic30 _ _ Shared02.fact672 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1436 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic30 _ _ Shared02.fact1023 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1437 : TopologyByExample.SoberSpace (sp60) :=
  propLogic30 _ _ Shared02.fact725 («conditional_rule.open-extension-sober» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1438 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic31 _ _ Shared02.fact696 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1439 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic31 _ _ Shared02.fact722 («conditional_rule.open-extension-scott» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1440 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic31 _ _ Shared02.fact698 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1441 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic31 _ _ Shared02.fact697 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1442 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic30 _ _ Shared02.fact665 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1443 : CompactSpace (sp60) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1444 : LocallyCompactSpace (sp60) :=
  propLogic30 _ _ Shared02.fact664 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1445 : PrespectralSpace (sp60) :=
  propLogic30 _ _ Shared02.fact662 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1446 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  propLogic31 _ _ Shared02.fact658 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1447 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic31 _ _ Shared02.fact1020 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1448 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h3046 : Nonempty TopologyByExample.TwoLimitSequence := condition149
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1449 : ¬(Finite TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ Shared02.fact1020 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1450 : ¬(Finite (sp60)) :=
  propLogic31 _ _ fact1449 («conditional_rule.open-extension-finite» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1451 : Countable (sp60) :=
  propLogic30 _ _ Shared02.fact669 («conditional_rule.open-extension-countable» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1452 : FirstCountableTopology (sp60) :=
  propLogic30 _ _ Shared02.fact717 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1453 : SecondCountableTopology (sp60) :=
  propLogic30 _ _ Shared02.fact667 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1454 : BaireSpace (sp60) :=
  propLogic30 _ _ Shared02.fact700 («conditional_rule.open-extension-baire» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1455 : T0Space (sp60) :=
  propLogic30 _ _ Shared02.fact683 («conditional_rule.open-extension-t0» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1456 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic61 _ _ _ Shared03.fact1117 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1457 : ¬(T1Space (sp16)) :=
  propLogic58 _ _ _ Shared03.fact760 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1458 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic58 _ _ _ Shared03.fact743 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1459 : ¬(T2Space (sp16)) :=
  propLogic58 _ _ _ Shared03.fact762 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1460 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic61 _ _ _ Shared03.fact1109 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1461 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic61 _ _ _ Shared03.fact1121 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1462 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic61 _ _ _ Shared03.fact1116 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1463 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic61 _ _ _ Shared03.fact1100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1464 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic65 _ _ _ Shared02.fact357 Shared03.fact1114 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1465 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic61 _ _ _ Shared03.fact1101 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1466 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic61 _ _ _ Shared03.fact1104 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1467 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic65 _ _ _ Shared03.fact734 Shared03.fact1108 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1468 : CompactSpace (sp16) :=
  propLogic65 _ _ _ Shared03.fact729 Shared03.fact1106 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1469 : LocallyCompactSpace (sp16) :=
  propLogic65 _ _ _ Shared03.fact733 Shared03.fact1113 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1470 : PrespectralSpace (sp16) :=
  propLogic65 _ _ _ Shared03.fact731 Shared03.fact1107 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1471 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic58 _ _ _ Shared03.fact727 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1472 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic58 _ _ _ Shared03.fact746 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1473 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic58 _ _ _ Shared03.fact767 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1474 : ¬(Finite (sp16)) :=
  propLogic58 _ _ _ Shared03.fact739 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1475 : Countable (sp45) :=
  propLogic65 _ _ _ fact639 Shared03.fact278 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1476 : Countable (sp16) :=
  propLogic65 _ _ _ Shared03.fact749 fact1475 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1477 : FirstCountableTopology (sp16) :=
  propLogic65 _ _ _ Shared03.fact741 Shared03.fact1111 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1478 : SecondCountableTopology (sp16) :=
  propLogic65 _ _ _ Shared03.fact750 Shared03.fact1115 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1479 : BaireSpace (sp16) :=
  propLogic65 _ _ _ Shared03.fact721 Shared03.fact1103 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1480 : T0Space (sp16) :=
  propLogic65 _ _ _ Shared03.fact755 Shared03.fact1118 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp45)))
private theorem fact1481 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic40 _ _ _ Shared03.fact504 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1482 : ¬(T1Space (sp54)) :=
  propLogic41 _ _ _ Shared03.fact760 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1483 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic41 _ _ _ Shared03.fact743 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1484 : ¬(T2Space (sp54)) :=
  propLogic41 _ _ _ Shared03.fact762 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1485 : TopologyByExample.DSpace (sp54) :=
  propLogic42 _ _ _ Shared03.fact737 Shared00.fact1026 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1486 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic42 _ _ _ Shared02.fact364 Shared03.fact515 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1487 : TopologyByExample.SoberSpace (sp54) :=
  propLogic42 _ _ _ Shared03.fact752 Shared03.fact514 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1488 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic40 _ _ _ Shared03.fact505 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1489 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic40 _ _ _ Shared03.fact509 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1490 : CompactSpace (sp54) :=
  propLogic42 _ _ _ Shared03.fact729 Shared03.fact520 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1491 : PrespectralSpace (sp54) :=
  propLogic42 _ _ _ Shared03.fact731 Shared03.fact512 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1492 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic41 _ _ _ Shared03.fact746 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1493 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic41 _ _ _ Shared03.fact767 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1494 : ¬(Finite (sp54)) :=
  propLogic41 _ _ _ Shared03.fact739 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1495 : Countable (sp54) :=
  propLogic42 _ _ _ Shared03.fact749 fact639 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1496 : BaireSpace (sp54) :=
  propLogic42 _ _ _ Shared03.fact721 Shared03.fact1102 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1497 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic61 _ _ _ Shared03.fact1117 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1498 : ¬(T1Space (sp15)) :=
  propLogic58 _ _ _ Shared03.fact200 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1499 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic58 _ _ _ Shared03.fact188 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1500 : ¬(T2Space (sp15)) :=
  propLogic58 _ _ _ Shared03.fact201 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1501 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic61 _ _ _ Shared03.fact1109 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1502 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic61 _ _ _ Shared03.fact1121 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1503 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic61 _ _ _ Shared03.fact1116 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1504 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic61 _ _ _ Shared03.fact1100 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1505 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic65 _ _ _ Shared03.fact193 Shared03.fact1114 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1506 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic61 _ _ _ Shared03.fact1101 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1507 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic61 _ _ _ Shared03.fact1104 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1508 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic65 _ _ _ Shared03.fact180 Shared03.fact1108 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1509 : ¬(CompactSpace (sp15)) :=
  propLogic58 _ _ _ Shared03.fact176 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1510 : LocallyCompactSpace (sp15) :=
  propLogic65 _ _ _ Shared03.fact179 Shared03.fact1113 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1511 : PrespectralSpace (sp15) :=
  propLogic65 _ _ _ Shared03.fact177 Shared03.fact1107 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1512 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic65 _ _ _ Shared03.fact173 Shared03.fact1105 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1513 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic58 _ _ _ Shared03.fact189 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1514 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic58 _ _ _ Shared03.fact187 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1515 : ¬(Finite (sp15)) :=
  propLogic58 _ _ _ Shared03.fact183 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1516 : Countable (sp15) :=
  propLogic65 _ _ _ Shared03.fact181 fact1475 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1517 : FirstCountableTopology (sp15) :=
  propLogic65 _ _ _ Shared03.fact184 Shared03.fact1111 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1518 : SecondCountableTopology (sp15) :=
  propLogic65 _ _ _ Shared03.fact194 Shared03.fact1115 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1519 : BaireSpace (sp15) :=
  propLogic65 _ _ _ Shared03.fact170 Shared03.fact1103 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1520 : T0Space (sp15) :=
  propLogic65 _ _ _ Shared03.fact197 Shared03.fact1118 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1521 : TopologyByExample.DSpace (sp52) :=
  propLogic42 _ _ _ Shared03.fact182 Shared00.fact1026 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1522 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic42 _ _ _ Shared03.fact202 Shared03.fact515 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1523 : TopologyByExample.SoberSpace (sp52) :=
  propLogic42 _ _ _ Shared03.fact195 Shared03.fact514 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1524 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic42 _ _ _ Shared03.fact173 Shared03.fact1086 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1525 : Countable (sp52) :=
  propLogic42 _ _ _ Shared03.fact181 fact639 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1526 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic35 _ _ fact1497 («conditional_rule.open-extension-t-d» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1527 : Nonempty (sp15) := by
  have h3206 : Nonempty TopologyByExample.KhalimskyLine := condition723
  let : Nonempty TopologyByExample.KhalimskyLine := h3206
  have h3205 : Nonempty (sp15) := inferInstance
  exact h3205
private theorem fact1528 : ¬(T1Space (sp4)) :=
  have _h3207 : Nonempty (sp15) := condition1527
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp15)))
private theorem fact1529 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h3210 : Nonempty (sp15) := condition1527
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp15)))
private theorem fact1530 : ¬(T2Space (sp4)) :=
  have _h3213 : Nonempty (sp15) := condition1527
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp15)))
private theorem fact1531 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic35 _ _ fact1501 («conditional_rule.open-extension-d-space» (X := (sp15)))
private theorem fact1532 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic35 _ _ fact1502 («conditional_rule.open-extension-well-filtered» (X := (sp15)))
private theorem fact1533 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic35 _ _ fact1503 («conditional_rule.open-extension-sober» (X := (sp15)))
private theorem fact1534 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic35 _ _ fact1504 («conditional_rule.open-extension-alexandrov» (X := (sp15)))
private theorem fact1535 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic36 _ _ fact1505 («conditional_rule.open-extension-scott» (X := (sp15)))
private theorem fact1536 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic35 _ _ fact1506 («conditional_rule.open-extension-b-space» (X := (sp15)))
private theorem fact1537 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic35 _ _ fact1507 («conditional_rule.open-extension-c-space» (X := (sp15)))
private theorem fact1538 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic36 _ _ fact1508 («conditional_rule.open-extension-core-compact» (X := (sp15)))
private theorem fact1539 : CompactSpace (sp4) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp15)))
private theorem fact1540 : LocallyCompactSpace (sp4) :=
  propLogic36 _ _ fact1510 («conditional_rule.open-extension-locally-compact» (X := (sp15)))
private theorem fact1541 : PrespectralSpace (sp4) :=
  propLogic36 _ _ fact1511 («conditional_rule.open-extension-compact-open-basis» (X := (sp15)))
private theorem fact1542 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic36 _ _ fact1512 («conditional_rule.open-extension-coherent» (X := (sp15)))
private theorem fact1543 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic35 _ _ fact1513 («conditional_rule.open-extension-noetherian» (X := (sp15)))
private theorem fact1544 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h3242 : Nonempty (sp15) := condition1527
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact1545 : ¬(Finite (sp4)) :=
  propLogic35 _ _ fact1515 («conditional_rule.open-extension-finite» (X := (sp15)))
private theorem fact1546 : Countable (sp4) :=
  propLogic36 _ _ fact1516 («conditional_rule.open-extension-countable» (X := (sp15)))
private theorem fact1547 : FirstCountableTopology (sp4) :=
  propLogic36 _ _ fact1517 («conditional_rule.open-extension-first-countable» (X := (sp15)))
private theorem fact1548 : SecondCountableTopology (sp4) :=
  propLogic36 _ _ fact1518 («conditional_rule.open-extension-second-countable» (X := (sp15)))
private theorem fact1549 : BaireSpace (sp4) :=
  propLogic36 _ _ fact1519 («conditional_rule.open-extension-baire» (X := (sp15)))
private theorem fact1550 : T0Space (sp4) :=
  propLogic36 _ _ fact1520 («conditional_rule.open-extension-t0» (X := (sp15)))
private theorem fact1551 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic35 _ _ Shared02.fact830 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1552 : Nonempty (sp52) := by
  have h3260 : Nonempty TopologyByExample.KhalimskyLine := condition723
  let : Nonempty TopologyByExample.KhalimskyLine := h3260
  have h3259 : Nonempty (sp52) := inferInstance
  exact h3259
private theorem fact1553 : ¬(T1Space (sp30)) :=
  have _h3261 : Nonempty (sp52) := condition1552
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact1554 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3264 : Nonempty (sp52) := condition1552
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact1555 : ¬(T2Space (sp30)) :=
  have _h3267 : Nonempty (sp52) := condition1552
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact1556 : TopologyByExample.DSpace (sp30) :=
  propLogic36 _ _ fact1521 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact1557 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic36 _ _ fact1522 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact1558 : TopologyByExample.SoberSpace (sp30) :=
  propLogic36 _ _ fact1523 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact1559 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic35 _ _ Shared02.fact805 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact1560 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic36 _ _ Shared02.fact828 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact1561 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic35 _ _ Shared02.fact808 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact1562 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic35 _ _ Shared02.fact811 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact1563 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic36 _ _ Shared02.fact818 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact1564 : CompactSpace (sp30) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact1565 : LocallyCompactSpace (sp30) :=
  propLogic36 _ _ Shared02.fact824 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact1566 : PrespectralSpace (sp30) :=
  propLogic36 _ _ Shared02.fact815 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact1567 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic36 _ _ fact1524 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact1568 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic35 _ _ Shared02.fact825 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact1569 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3296 : Nonempty (sp52) := condition1552
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1570 : ¬(Finite (sp30)) :=
  propLogic35 _ _ Shared02.fact819 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact1571 : Countable (sp30) :=
  propLogic36 _ _ fact1525 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact1572 : FirstCountableTopology (sp30) :=
  propLogic36 _ _ Shared02.fact822 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact1573 : SecondCountableTopology (sp30) :=
  propLogic36 _ _ Shared02.fact829 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact1574 : BaireSpace (sp30) :=
  propLogic36 _ _ Shared02.fact810 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact1575 : T0Space (sp30) :=
  propLogic36 _ _ Shared02.fact831 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact1576 : TopologicalSpace.NoetherianSpace (sp45) :=
  propLogic65 _ _ _ Shared03.fact511 Shared03.fact272 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
-- 10000000000101100000000: sum(thomas-plank, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (26625 : Nat).testBit i.val) :=
  Core.mk_realises 26625 (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true fact11) (dec_false fact12) (dec_true fact13) (dec_true fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26625 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact23, realises44⟩
-- 00000000000111010000000: sum(torus, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact36, fact37, fact39, fact42, fact43, fact45, fact46, fact47, fact48, fact49, fact50, fact51⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (47104 : Nat).testBit i.val) :=
  Core.mk_realises 47104 (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_true fact36) (dec_true fact37) (dec_true fact39) (dec_false fact42) (dec_true fact43) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47104 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact52, realises98⟩
-- 10000000000111010000000: sum(torus, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (47105 : Nat).testBit i.val) :=
  Core.mk_realises 47105 (dec_true fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_true fact64) (dec_true fact65) (dec_true fact66) (dec_false fact67) (dec_true fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47105 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact76, realises99⟩
-- 00001000000111010000000: sum(torus, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (47120 : Nat).testBit i.val) :=
  Core.mk_realises 47120 (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_true fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_true fact88) (dec_true fact89) (dec_true fact90) (dec_false fact91) (dec_true fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47120 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact100, realises100⟩
-- 11001000000111010000000: sum(torus, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (47123 : Nat).testBit i.val) :=
  Core.mk_realises 47123 (dec_true fact101) (dec_true fact102) (dec_false fact103) (dec_false fact104) (dec_true fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_true fact112) (dec_true fact113) (dec_true fact114) (dec_false fact115) (dec_true fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47123 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact124, realises102⟩
-- 00000000000000000001000: sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524288 : Nat).testBit i.val) :=
  Core.mk_realises 524288 (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_true fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact148, realises131⟩
-- 00001000000000000001000: product(two-limit-sequence, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (524304 : Nat).testBit i.val) :=
  Core.mk_realises 524304 (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_true fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_true fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524304 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact174, realises133⟩
-- 11001000000000000001000: sum(rationals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact193, fact194, fact196, fact197, fact198, fact199, fact200⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (524307 : Nat).testBit i.val) :=
  Core.mk_realises 524307 (dec_true fact175) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_true fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact193) (dec_false fact194) (dec_false fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524307 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact201, realises135⟩
-- 00000000000010000001000: open-extension(sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact202, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (528384 : Nat).testBit i.val) :=
  Core.mk_realises 528384 (dec_false fact202) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_true fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_true fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact226, realises144⟩
-- 00001000000010000001000: open-extension(product(two-limit-sequence, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact227, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (528400 : Nat).testBit i.val) :=
  Core.mk_realises 528400 (dec_false fact227) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_true fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528400 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact251, realises146⟩
-- 11001000000111100001000: product(two-limit-sequence, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared02.fact682, Shared02.fact685, Shared02.fact675, Shared02.fact686, Shared02.fact673, Shared02.fact687, Shared02.fact680, Shared02.fact652, Shared02.fact678, Shared02.fact655, Shared02.fact657, Shared02.fact666, Shared02.fact661, Shared02.fact676, Shared02.fact663, Shared02.fact659, fact192, Shared02.fact688, fact195, Shared02.fact670, Shared02.fact674, Shared02.fact679, Shared02.fact656⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (555027 : Nat).testBit i.val) :=
  Core.mk_realises 555027 (dec_true Shared02.fact682) (dec_true Shared02.fact685) (dec_false Shared02.fact675) (dec_false Shared02.fact686) (dec_true Shared02.fact673) (dec_false Shared02.fact687) (dec_false Shared02.fact680) (dec_false Shared02.fact652) (dec_false Shared02.fact678) (dec_false Shared02.fact655) (dec_false Shared02.fact657) (dec_true Shared02.fact666) (dec_true Shared02.fact661) (dec_true Shared02.fact676) (dec_true Shared02.fact663) (dec_false Shared02.fact659) (dec_false fact192) (dec_false Shared02.fact688) (dec_false fact195) (dec_true Shared02.fact670) (dec_false Shared02.fact674) (dec_false Shared02.fact679) (dec_false Shared02.fact656)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555027 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared02.fact684, realises165⟩
-- 00000000100101000000100: sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness232 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact261, fact262, fact264, fact266, fact267, fact269, fact270, fact272, fact273, fact274, fact275, fact276, fact278, fact280, fact281⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises232 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1059072 : Nat).testBit i.val) :=
  Core.mk_realises 1059072 (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_true fact261) (dec_false fact262) (dec_false fact264) (dec_true fact266) (dec_false fact267) (dec_true fact269) (dec_false fact270) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_true fact278) (dec_false fact280) (dec_false fact281)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow232 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1059072 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact283, realises232⟩
-- 00000000100111000000100: open-extension(sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness240 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) := ⟨fact284, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises240 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (1063168 : Nat).testBit i.val) :=
  Core.mk_realises 1063168 (dec_false fact284) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296) (dec_true fact297) (dec_true fact298) (dec_true fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_true fact306) (dec_false fact307) (dec_false fact308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow240 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1063168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, fact309, realises240⟩
-- 00000000100101100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness248 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact319, fact320, fact322, fact323, fact324, fact326, fact327, fact329, fact330, fact332, fact333, fact334, fact336, fact337, fact338, fact339⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises248 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1075456 : Nat).testBit i.val) :=
  Core.mk_realises 1075456 (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact319) (dec_true fact320) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_false fact326) (dec_true fact327) (dec_true fact329) (dec_false fact330) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact336) (dec_true fact337) (dec_false fact338) (dec_false fact339)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow248 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact340, realises248⟩
-- 10000000000111010000100: sum(torus, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness288 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact349, fact350, fact352, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact365, fact366, fact367⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises288 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1095681 : Nat).testBit i.val) :=
  Core.mk_realises 1095681 (dec_true fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact349) (dec_false fact350) (dec_false fact352) (dec_false fact354) (dec_true fact355) (dec_true fact356) (dec_true fact357) (dec_false fact358) (dec_true fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_true fact365) (dec_false fact366) (dec_false fact367)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow288 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095681 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact368, realises288⟩
-- 00000000100101110000100: sum(discrete-reals, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness300 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact369, fact371, fact373, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact390, fact391, fact392, fact393, fact394, fact395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises300 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1108224 : Nat).testBit i.val) :=
  Core.mk_realises 1108224 (dec_false fact369) (dec_false fact371) (dec_false fact373) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_true fact380) (dec_false fact381) (dec_false fact382) (dec_true fact383) (dec_false fact384) (dec_true fact385) (dec_true fact386) (dec_true fact387) (dec_false fact388) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_true fact393) (dec_false fact394) (dec_false fact395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow300 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1108224 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact396, realises300⟩
-- 00000000100101000000110: sum(real-scott, sum(poset-two-zeros, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness344 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact406, fact407, fact409, fact411, fact412, fact414, fact415, fact417, fact418, fact419, fact420, fact421, fact423, fact425, fact426⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises344 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3156224 : Nat).testBit i.val) :=
  Core.mk_realises 3156224 (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_true fact406) (dec_false fact407) (dec_false fact409) (dec_true fact411) (dec_false fact412) (dec_true fact414) (dec_false fact415) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_true fact423) (dec_true fact425) (dec_false fact426)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow344 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3156224 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact428, realises344⟩
-- 10001000000111000000110: sum(torus, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness350 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact451, fact452⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises350 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3160081 : Nat).testBit i.val) :=
  Core.mk_realises 3160081 (dec_true fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_true fact440) (dec_true fact441) (dec_true fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_true fact449) (dec_true fact451) (dec_false fact452)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow350 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160081 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact453, realises350⟩
-- 11001000000111000000110: sum(torus, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness351 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises351 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3160083 : Nat).testBit i.val) :=
  Core.mk_realises 3160083 (dec_true fact454) (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_true fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_true fact465) (dec_true fact466) (dec_true fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_true fact474) (dec_true fact475) (dec_false fact476)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow351 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160083 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact477, realises351⟩
-- 00000000100111000000110: open-extension(sum(real-scott, sum(poset-two-zeros, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness352 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact478, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises352 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (3160320 : Nat).testBit i.val) :=
  Core.mk_realises 3160320 (dec_false fact478) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_true fact487) (dec_false fact488) (dec_false fact489) (dec_true fact490) (dec_true fact491) (dec_true fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_true fact499) (dec_true fact500) (dec_false fact501)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow352 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, fact502, realises352⟩
-- 00000000100101010000110: sum(real-scott, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness392 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨Shared03.fact1097, fact503, fact504, fact505, Shared03.fact1091, Shared03.fact1099, Shared03.fact1096, Shared03.fact1082, Shared03.fact1095, Shared03.fact1083, Shared03.fact1085, Shared03.fact1090, Shared03.fact1088, Shared03.fact1093, Shared03.fact1089, Shared03.fact1087, fact506, fact507, fact508, fact509, Shared03.fact1092, fact510, Shared03.fact1084⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises392 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (3188992 : Nat).testBit i.val) :=
  Core.mk_realises 3188992 (dec_false Shared03.fact1097) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false Shared03.fact1091) (dec_false Shared03.fact1099) (dec_false Shared03.fact1096) (dec_false Shared03.fact1082) (dec_true Shared03.fact1095) (dec_false Shared03.fact1083) (dec_false Shared03.fact1085) (dec_true Shared03.fact1090) (dec_false Shared03.fact1088) (dec_true Shared03.fact1093) (dec_false Shared03.fact1089) (dec_true Shared03.fact1087) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_true Shared03.fact1092) (dec_true fact510) (dec_false Shared03.fact1084)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow392 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared03.fact1098, realises392⟩
-- 10000000000111010000110: sum(torus, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness396 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises396 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3192833 : Nat).testBit i.val) :=
  Core.mk_realises 3192833 (dec_true fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_true fact523) (dec_true fact524) (dec_true fact525) (dec_false fact526) (dec_true fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_true fact532) (dec_true fact533) (dec_false fact534)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow396 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192833 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact535, realises396⟩
-- 00001000000111010000110: sum(torus, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness397 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises397 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3192848 : Nat).testBit i.val) :=
  Core.mk_realises 3192848 (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_true fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_true fact547) (dec_true fact548) (dec_true fact549) (dec_false fact550) (dec_true fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_true fact556) (dec_true fact557) (dec_false fact558)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow397 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192848 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact559, realises397⟩
-- 11001000000111010000110: sum(torus, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness399 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) := ⟨fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises399 : Core.studyRow ((Circle × Circle) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3192851 : Nat).testBit i.val) :=
  Core.mk_realises 3192851 (dec_true fact560) (dec_true fact561) (dec_false fact562) (dec_false fact563) (dec_true fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_true fact571) (dec_true fact572) (dec_true fact573) (dec_false fact574) (dec_true fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_true fact580) (dec_true fact581) (dec_false fact582)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow399 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192851 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (CofiniteTopology ℕ)), inferInstance, fact583, realises399⟩
-- 00000000100111010000110: open-extension(sum(real-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness400 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact584, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises400 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3193088 : Nat).testBit i.val) :=
  Core.mk_realises 3193088 (dec_false fact584) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_true fact593) (dec_false fact594) (dec_false fact595) (dec_true fact596) (dec_true fact597) (dec_true fact598) (dec_false fact599) (dec_true fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_true fact605) (dec_true fact606) (dec_false fact607)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow400 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3193088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact608, realises400⟩
-- 00000000100101100001110: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness439 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact618, fact620, fact622, fact624, fact626, fact628, fact630, fact632, fact634, fact636, fact637, fact638, fact641, fact643, fact645, fact646⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises439 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3696896 : Nat).testBit i.val) :=
  Core.mk_realises 3696896 (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact618) (dec_true fact620) (dec_false fact622) (dec_false fact624) (dec_true fact626) (dec_false fact628) (dec_true fact630) (dec_true fact632) (dec_false fact634) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_true fact641) (dec_true fact643) (dec_true fact645) (dec_false fact646)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow439 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact648, realises439⟩
-- 11001000000111100001110: sum(cofinite-naturals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness448 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises448 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (3700755 : Nat).testBit i.val) :=
  Core.mk_realises 3700755 (dec_true fact649) (dec_true fact650) (dec_false fact651) (dec_false fact652) (dec_true fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_true fact660) (dec_true fact661) (dec_true fact662) (dec_true fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_true fact668) (dec_true fact669) (dec_true fact670) (dec_false fact671)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow448 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700755 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact672, realises448⟩
-- 00000000100111100001110: sum(poset-two-zeros, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness449 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact693, fact694, fact695, fact696⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises449 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3700992 : Nat).testBit i.val) :=
  Core.mk_realises 3700992 (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_true fact681) (dec_false fact682) (dec_false fact683) (dec_true fact684) (dec_true fact685) (dec_true fact686) (dec_true fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_true fact693) (dec_true fact694) (dec_true fact695) (dec_false fact696)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow449 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact697, realises449⟩
-- 00000000100101110001110: sum(khalimsky-line, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness473 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises473 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3729664 : Nat).testBit i.val) :=
  Core.mk_realises 3729664 (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_true fact706) (dec_false fact707) (dec_false fact708) (dec_true fact709) (dec_false fact710) (dec_true fact711) (dec_true fact712) (dec_true fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_true fact717) (dec_true fact718) (dec_true fact719) (dec_false fact720)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow473 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact721, realises473⟩
-- 00000000100111110001110: open-extension(sum(khalimsky-line, sum(nat-upper-alexandrov, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness483 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact722, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises483 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (3733760 : Nat).testBit i.val) :=
  Core.mk_realises 3733760 (dec_false fact722) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_true fact732) (dec_false fact733) (dec_false fact734) (dec_true fact735) (dec_true fact736) (dec_true fact737) (dec_true fact738) (dec_true fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_true fact743) (dec_true fact744) (dec_true fact745) (dec_false fact746)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow483 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, fact747, realises483⟩
-- 00000000100111111001110: sum(nat-upper-alexandrov, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness493 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨Shared00.fact956, fact370, fact372, fact374, Shared00.fact943, Shared00.fact958, Shared00.fact955, Shared00.fact924, Shared00.fact948, Shared00.fact925, Shared00.fact928, Shared00.fact941, Shared00.fact935, Shared00.fact946, Shared00.fact937, Shared00.fact932, fact748, fact389, fact749, fact692, Shared00.fact945, Shared00.fact951, Shared00.fact927⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises493 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (3799296 : Nat).testBit i.val) :=
  Core.mk_realises 3799296 (dec_false Shared00.fact956) (dec_false fact370) (dec_false fact372) (dec_false fact374) (dec_false Shared00.fact943) (dec_false Shared00.fact958) (dec_false Shared00.fact955) (dec_false Shared00.fact924) (dec_true Shared00.fact948) (dec_false Shared00.fact925) (dec_false Shared00.fact928) (dec_true Shared00.fact941) (dec_true Shared00.fact935) (dec_true Shared00.fact946) (dec_true Shared00.fact937) (dec_true Shared00.fact932) (dec_true fact748) (dec_false fact389) (dec_false fact749) (dec_true fact692) (dec_true Shared00.fact945) (dec_true Shared00.fact951) (dec_false Shared00.fact927)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow493 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared00.fact957, realises493⟩
-- 11001000000111000000001: sum(torus, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness543 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises543 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4208659 : Nat).testBit i.val) :=
  Core.mk_realises 4208659 (dec_true fact750) (dec_true fact751) (dec_false fact752) (dec_false fact753) (dec_true fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_true fact761) (dec_true fact762) (dec_true fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_true fact772)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow543 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208659 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact773, realises543⟩
-- 10000000000101100000001: sum(thomas-plank, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness553 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises553 : Core.studyRow ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4220929 : Nat).testBit i.val) :=
  Core.mk_realises 4220929 (dec_true fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_true fact785) (dec_false fact786) (dec_true fact787) (dec_true fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_true fact796)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow553 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact797, realises553⟩
-- 10001110000101100000001: product(thomas-plank, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness558 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact798, fact801, fact802, fact803, fact804, fact806, fact805, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises558 : Core.studyRow ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4221041 : Nat).testBit i.val) :=
  Core.mk_realises 4221041 (dec_true fact798) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_true fact804) (dec_true fact806) (dec_true fact805) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_true fact811) (dec_false fact812) (dec_true fact813) (dec_true fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_true fact822)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow558 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221041 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact823, realises558⟩
-- 00000000000111010000001: sum(torus, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness622 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises622 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4241408 : Nat).testBit i.val) :=
  Core.mk_realises 4241408 (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_true fact835) (dec_true fact836) (dec_true fact837) (dec_false fact838) (dec_true fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_true fact846)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow622 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241408 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact847, realises622⟩
-- 10000000000111010000001: closed-extension(sum(torus, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness623 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact848, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises623 : Core.studyRow (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4241409 : Nat).testBit i.val) :=
  Core.mk_realises 4241409 (dec_true fact848) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_true fact861) (dec_true fact862) (dec_true fact863) (dec_false fact864) (dec_true fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_true fact872)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow623 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241409 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact873, realises623⟩
-- 00001000000111010000001: sum(torus, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness624 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises624 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4241424 : Nat).testBit i.val) :=
  Core.mk_realises 4241424 (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_true fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_true fact885) (dec_true fact886) (dec_true fact887) (dec_false fact888) (dec_true fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_true fact896)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow624 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241424 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact897, realises624⟩
-- 11001000000111010000001: sum(torus, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness626 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (CompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) := ⟨fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises626 : Core.studyRow ((Circle × Circle) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4241427 : Nat).testBit i.val) :=
  Core.mk_realises 4241427 (dec_true fact898) (dec_true fact899) (dec_false fact900) (dec_false fact901) (dec_true fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_true fact909) (dec_true fact910) (dec_true fact911) (dec_false fact912) (dec_true fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_true fact920)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow626 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241427 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (CofiniteTopology ℝ)), inferInstance, fact921, realises626⟩
-- 00001110000111010000001: sum(torus, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness627 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises627 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4241520 : Nat).testBit i.val) :=
  Core.mk_realises 4241520 (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_true fact926) (dec_true fact927) (dec_true fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_true fact933) (dec_true fact934) (dec_true fact935) (dec_false fact936) (dec_true fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_true fact944)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow627 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241520 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact945, realises627⟩
-- 00000000000000000001001: closed-extension(sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness673 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises673 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  Core.mk_realises 4718592 (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_true fact965) (dec_false fact966) (dec_false fact967) (dec_true fact968)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow673 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact969, realises673⟩
-- 00001000000000000001001: closed-extension(product(two-limit-sequence, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness675 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises675 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4718608 : Nat).testBit i.val) :=
  Core.mk_realises 4718608 (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_true fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_true fact989) (dec_false fact990) (dec_false fact991) (dec_true fact992)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow675 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact993, realises675⟩
-- 00000000000010000001001: closed-extension(open-extension(sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness684 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact994, fact996, fact998, fact1002, fact995, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact997, fact1013, fact1020, fact1021, fact1022, fact1018, fact1023, fact1024⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises684 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (4722688 : Nat).testBit i.val) :=
  Core.mk_realises 4722688 (dec_false fact994) (dec_false fact996) (dec_false fact998) (dec_false fact1002) (dec_false fact995) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_true fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact997) (dec_false fact1013) (dec_false fact1020) (dec_false fact1021) (dec_true fact1022) (dec_false fact1018) (dec_false fact1023) (dec_true fact1024)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow684 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1025, realises684⟩
-- 00001000000010000001001: closed-extension(open-extension(product(two-limit-sequence, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness686 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1026, fact1027, fact1029, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1028, fact1045, fact1052, fact1053, fact1054, fact1050, fact1055, fact1056⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises686 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4722704 : Nat).testBit i.val) :=
  Core.mk_realises 4722704 (dec_false fact1026) (dec_false fact1027) (dec_false fact1029) (dec_false fact1033) (dec_true fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_true fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1028) (dec_false fact1045) (dec_false fact1052) (dec_false fact1053) (dec_true fact1054) (dec_false fact1050) (dec_false fact1055) (dec_true fact1056)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow686 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722704 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1057, realises686⟩
-- 10000000000111000000101: sum(torus, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness769 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises769 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5257217 : Nat).testBit i.val) :=
  Core.mk_realises 5257217 (dec_true fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_true fact1069) (dec_true fact1070) (dec_true fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_true fact1078) (dec_false fact1079) (dec_true fact1080)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow769 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257217 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1081, realises769⟩
-- 00000000100101100000101: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness787 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises787 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (5269760 : Nat).testBit i.val) :=
  Core.mk_realises 5269760 (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_true fact1090) (dec_false fact1091) (dec_false fact1092) (dec_true fact1093) (dec_false fact1094) (dec_true fact1095) (dec_true fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_true fact1102) (dec_false fact1103) (dec_true fact1104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow787 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact1105, realises787⟩
-- 00001110100101100000101: sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness788 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact310, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact318, fact260, fact321, fact263, fact265, fact325, fact268, fact328, fact271, fact331, fact1112, fact1113, fact335, fact277, fact279, fact1114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises788 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5269872 : Nat).testBit i.val) :=
  Core.mk_realises 5269872 (dec_false fact310) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_true fact1109) (dec_true fact1110) (dec_true fact1111) (dec_false fact318) (dec_true fact260) (dec_false fact321) (dec_false fact263) (dec_true fact265) (dec_false fact325) (dec_true fact268) (dec_true fact328) (dec_false fact271) (dec_false fact331) (dec_false fact1112) (dec_false fact1113) (dec_false fact335) (dec_true fact277) (dec_false fact279) (dec_true fact1114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow788 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269872 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact282, realises788⟩
-- 00000000000111010000101: sum(torus, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness837 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises837 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5289984 : Nat).testBit i.val) :=
  Core.mk_realises 5289984 (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_true fact1126) (dec_true fact1127) (dec_true fact1128) (dec_false fact1129) (dec_true fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_true fact1135) (dec_false fact1136) (dec_true fact1137)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow837 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5289984 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1138, realises837⟩
-- 10000000000111010000101: sum(torus, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness838 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises838 : Core.studyRow ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5289985 : Nat).testBit i.val) :=
  Core.mk_realises 5289985 (dec_true fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_true fact1150) (dec_true fact1151) (dec_true fact1152) (dec_false fact1153) (dec_true fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_true fact1159) (dec_false fact1160) (dec_true fact1161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow838 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5289985 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1162, realises838⟩
-- 00000000100101110000101: sum(discrete-reals, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness855 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises855 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5302528 : Nat).testBit i.val) :=
  Core.mk_realises 5302528 (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_true fact1171) (dec_false fact1172) (dec_false fact1173) (dec_true fact1174) (dec_false fact1175) (dec_true fact1176) (dec_true fact1177) (dec_true fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_true fact1183) (dec_false fact1184) (dec_true fact1185)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow855 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302528 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1186, realises855⟩
-- 00001110100101110000101: sum(discrete-reals, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness856 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨Shared00.fact830, Shared00.fact833, Shared00.fact823, Shared00.fact835, fact1187, fact1188, fact1189, Shared00.fact801, Shared00.fact828, Shared00.fact804, Shared00.fact809, Shared00.fact815, Shared00.fact810, Shared00.fact824, fact1190, fact1191, Shared00.fact825, Shared00.fact838, Shared00.fact817, Shared00.fact816, Shared00.fact820, Shared00.fact829, Shared00.fact808⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises856 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5302640 : Nat).testBit i.val) :=
  Core.mk_realises 5302640 (dec_false Shared00.fact830) (dec_false Shared00.fact833) (dec_false Shared00.fact823) (dec_false Shared00.fact835) (dec_true fact1187) (dec_true fact1188) (dec_true fact1189) (dec_false Shared00.fact801) (dec_true Shared00.fact828) (dec_false Shared00.fact804) (dec_false Shared00.fact809) (dec_true Shared00.fact815) (dec_false Shared00.fact810) (dec_true Shared00.fact824) (dec_true fact1190) (dec_true fact1191) (dec_false Shared00.fact825) (dec_false Shared00.fact838) (dec_false Shared00.fact817) (dec_false Shared00.fact816) (dec_true Shared00.fact820) (dec_false Shared00.fact829) (dec_true Shared00.fact808)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow856 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302640 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared00.fact831, realises856⟩
-- 00000000000111111000101: product(closed-ray-omega-one, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness877 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) := ⟨Shared03.fact532, fact1194, fact1195, fact1196, Shared03.fact525, Shared03.fact534, Shared03.fact531, Shared03.fact507, Shared03.fact530, Shared03.fact510, Shared03.fact517, Shared03.fact524, Shared03.fact521, Shared03.fact529, Shared03.fact522, Shared03.fact519, Shared03.fact518, fact1197, fact1198, fact1199, Shared03.fact528, fact1200, Shared03.fact516⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises877 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5371904 : Nat).testBit i.val) :=
  Core.mk_realises 5371904 (dec_false Shared03.fact532) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false Shared03.fact525) (dec_false Shared03.fact534) (dec_false Shared03.fact531) (dec_false Shared03.fact507) (dec_false Shared03.fact530) (dec_false Shared03.fact510) (dec_false Shared03.fact517) (dec_true Shared03.fact524) (dec_true Shared03.fact521) (dec_true Shared03.fact529) (dec_true Shared03.fact522) (dec_true Shared03.fact519) (dec_true Shared03.fact518) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_true Shared03.fact528) (dec_false fact1200) (dec_true Shared03.fact516)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow877 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5371904 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared03.fact533, realises877⟩
-- 10001000000111000000111: closed-extension(sum(torus, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness918 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1201, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises918 : Core.studyRow (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7354385 : Nat).testBit i.val) :=
  Core.mk_realises 7354385 (dec_true fact1201) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_true fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_true fact1213) (dec_true fact1214) (dec_true fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_true fact1222) (dec_true fact1223) (dec_true fact1224)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow918 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1225, realises918⟩
-- 10000000000111010000111: sum(torus, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness979 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises979 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7387137 : Nat).testBit i.val) :=
  Core.mk_realises 7387137 (dec_true fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_true fact1237) (dec_true fact1238) (dec_true fact1239) (dec_false fact1240) (dec_true fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_true fact1246) (dec_true fact1247) (dec_true fact1248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow979 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387137 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1249, realises979⟩
-- 00001000000111010000111: closed-extension(sum(torus, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness980 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1250, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises980 : Core.studyRow (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7387152 : Nat).testBit i.val) :=
  Core.mk_realises 7387152 (dec_false fact1250) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_true fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_true fact1262) (dec_true fact1263) (dec_true fact1264) (dec_false fact1265) (dec_true fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_true fact1271) (dec_true fact1272) (dec_true fact1273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow980 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387152 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1274, realises980⟩
-- 10001000000111010000111: closed-extension(sum(torus, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness981 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1275, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises981 : Core.studyRow (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7387153 : Nat).testBit i.val) :=
  Core.mk_realises 7387153 (dec_true fact1275) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_true fact1287) (dec_true fact1288) (dec_true fact1289) (dec_false fact1290) (dec_true fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_true fact1296) (dec_true fact1297) (dec_true fact1298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow981 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387153 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1299, realises981⟩
-- 00001110000111010000111: sum(torus, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness982 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises982 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7387248 : Nat).testBit i.val) :=
  Core.mk_realises 7387248 (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_true fact1305) (dec_true fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_true fact1311) (dec_true fact1312) (dec_true fact1313) (dec_false fact1314) (dec_true fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_true fact1320) (dec_true fact1321) (dec_true fact1322)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow982 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387248 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1323, realises982⟩
-- 00001110000101100001111: sum(khalimsky-line, product(two-limit-sequence, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1032 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1032 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7891056 : Nat).testBit i.val) :=
  Core.mk_realises 7891056 (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_true fact1328) (dec_true fact1329) (dec_true fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_true fact1335) (dec_false fact1336) (dec_true fact1337) (dec_true fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_true fact1343) (dec_true fact1344) (dec_true fact1345) (dec_true fact1346)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1032 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1347, realises1032⟩
-- 10001110000101100001111: sum(khalimsky-line, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1033 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1033 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7891057 : Nat).testBit i.val) :=
  Core.mk_realises 7891057 (dec_true fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_true fact1352) (dec_true fact1353) (dec_true fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_true fact1359) (dec_false fact1360) (dec_true fact1361) (dec_true fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_true fact1367) (dec_true fact1368) (dec_true fact1369) (dec_true fact1370)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1033 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891057 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1371, realises1033⟩
-- 00000000100101100001111: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1035 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1035 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7891200 : Nat).testBit i.val) :=
  Core.mk_realises 7891200 (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_true fact1380) (dec_false fact1381) (dec_false fact1382) (dec_true fact1383) (dec_false fact1384) (dec_true fact1385) (dec_true fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_true fact1391) (dec_true fact1392) (dec_true fact1393) (dec_true fact1394)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1035 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1395, realises1035⟩
-- 00001110100101100001111: sum(two-chains-top-scott, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1036 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact609, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact617, fact619, fact621, fact623, fact625, fact627, fact629, fact631, fact633, fact635, fact1402, fact1403, fact640, fact642, fact644, fact1404⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1036 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7891312 : Nat).testBit i.val) :=
  Core.mk_realises 7891312 (dec_false fact609) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_true fact1399) (dec_true fact1400) (dec_true fact1401) (dec_false fact617) (dec_true fact619) (dec_false fact621) (dec_false fact623) (dec_true fact625) (dec_false fact627) (dec_true fact629) (dec_true fact631) (dec_false fact633) (dec_false fact635) (dec_false fact1402) (dec_false fact1403) (dec_true fact640) (dec_true fact642) (dec_true fact644) (dec_true fact1404)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1036 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact647, realises1036⟩
-- 10001000000111100001111: closed-extension(sum(cofinite-naturals, two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1046 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact1405, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1046 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (7895057 : Nat).testBit i.val) :=
  Core.mk_realises 7895057 (dec_true fact1405) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_true fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_true fact1418) (dec_true fact1419) (dec_true fact1420) (dec_true fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_true fact1426) (dec_true fact1427) (dec_true fact1428) (dec_true fact1429)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1046 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895057 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact1430, realises1046⟩
-- 10001110000111100001111: open-extension(two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1048 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) := ⟨fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1450, fact1451, fact1452, fact1453, fact1454⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1048 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7895153 : Nat).testBit i.val) :=
  Core.mk_realises 7895153 (dec_true fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_true fact1435) (dec_true fact1436) (dec_true fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_true fact1442) (dec_true fact1443) (dec_true fact1444) (dec_true fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1450) (dec_true fact1451) (dec_true fact1452) (dec_true fact1453) (dec_true fact1454)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1048 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895153 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)), inferInstance, fact1455, realises1048⟩
-- 11001110000111100001111: two-limit-sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1049 : (TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence) ∧ (T1Space TopologyByExample.TwoLimitSequence) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(T2Space TopologyByExample.TwoLimitSequence)) ∧ (TopologyByExample.DSpace TopologyByExample.TwoLimitSequence) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.TwoLimitSequence) ∧ (TopologyByExample.SoberSpace TopologyByExample.TwoLimitSequence) ∧ (¬(AlexandrovDiscrete TopologyByExample.TwoLimitSequence)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.TwoLimitSequence)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.TwoLimitSequence)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence) ∧ (CompactSpace TopologyByExample.TwoLimitSequence) ∧ (LocallyCompactSpace TopologyByExample.TwoLimitSequence) ∧ (PrespectralSpace TopologyByExample.TwoLimitSequence) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(Finite TopologyByExample.TwoLimitSequence)) ∧ (Countable TopologyByExample.TwoLimitSequence) ∧ (FirstCountableTopology TopologyByExample.TwoLimitSequence) ∧ (SecondCountableTopology TopologyByExample.TwoLimitSequence) ∧ (BaireSpace TopologyByExample.TwoLimitSequence) := ⟨Shared02.fact681, Shared02.fact671, Shared02.fact1019, Shared02.fact1021, Shared02.fact672, Shared02.fact1023, Shared02.fact725, Shared02.fact696, Shared02.fact722, Shared02.fact698, Shared02.fact697, Shared02.fact665, Shared02.fact660, Shared02.fact664, Shared02.fact662, Shared02.fact658, Shared02.fact1020, Shared02.fact1024, fact1449, Shared02.fact669, Shared02.fact717, Shared02.fact667, Shared02.fact700⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1049 : Core.studyRow (TopologyByExample.TwoLimitSequence) = (fun i ↦ (7895155 : Nat).testBit i.val) :=
  Core.mk_realises 7895155 (dec_true Shared02.fact681) (dec_true Shared02.fact671) (dec_false Shared02.fact1019) (dec_false Shared02.fact1021) (dec_true Shared02.fact672) (dec_true Shared02.fact1023) (dec_true Shared02.fact725) (dec_false Shared02.fact696) (dec_false Shared02.fact722) (dec_false Shared02.fact698) (dec_false Shared02.fact697) (dec_true Shared02.fact665) (dec_true Shared02.fact660) (dec_true Shared02.fact664) (dec_true Shared02.fact662) (dec_false Shared02.fact658) (dec_false Shared02.fact1020) (dec_false Shared02.fact1024) (dec_false fact1449) (dec_true Shared02.fact669) (dec_true Shared02.fact717) (dec_true Shared02.fact667) (dec_true Shared02.fact700)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1049 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895155 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TwoLimitSequence), inferInstance, Shared02.fact683, realises1049⟩
-- 00000000100111100001111: sum(poset-two-zeros, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1050 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1476, fact1477, fact1478, fact1479⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1050 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7895296 : Nat).testBit i.val) :=
  Core.mk_realises 7895296 (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_true fact1464) (dec_false fact1465) (dec_false fact1466) (dec_true fact1467) (dec_true fact1468) (dec_true fact1469) (dec_true fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_true fact1476) (dec_true fact1477) (dec_true fact1478) (dec_true fact1479)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1050 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1480, realises1050⟩
-- 00001110100111100001111: sum(poset-two-zeros, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1051 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact405, fact1489, fact408, fact410, fact1490, fact413, fact1491, fact416, fact1492, fact1493, fact1494, fact1495, fact422, fact424, fact1496⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1051 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7895408 : Nat).testBit i.val) :=
  Core.mk_realises 7895408 (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_true fact1485) (dec_true fact1486) (dec_true fact1487) (dec_false fact1488) (dec_true fact405) (dec_false fact1489) (dec_false fact408) (dec_true fact410) (dec_true fact1490) (dec_true fact413) (dec_true fact1491) (dec_false fact416) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_true fact1495) (dec_true fact422) (dec_true fact424) (dec_true fact1496)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1051 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact427, realises1051⟩
-- 00000000100101110001111: sum(khalimsky-line, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1077 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1077 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7923968 : Nat).testBit i.val) :=
  Core.mk_realises 7923968 (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_true fact1505) (dec_false fact1506) (dec_false fact1507) (dec_true fact1508) (dec_false fact1509) (dec_true fact1510) (dec_true fact1511) (dec_true fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_true fact1516) (dec_true fact1517) (dec_true fact1518) (dec_true fact1519)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1077 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1520, realises1077⟩
-- 00001110100101110001111: sum(khalimsky-line, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1078 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨Shared02.fact830, Shared02.fact832, Shared02.fact823, Shared02.fact833, fact1521, fact1522, fact1523, Shared02.fact805, Shared02.fact828, Shared02.fact808, Shared02.fact811, Shared02.fact818, Shared02.fact812, Shared02.fact824, Shared02.fact815, fact1524, Shared02.fact825, Shared02.fact834, Shared02.fact819, fact1525, Shared02.fact822, Shared02.fact829, Shared02.fact810⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1078 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7924080 : Nat).testBit i.val) :=
  Core.mk_realises 7924080 (dec_false Shared02.fact830) (dec_false Shared02.fact832) (dec_false Shared02.fact823) (dec_false Shared02.fact833) (dec_true fact1521) (dec_true fact1522) (dec_true fact1523) (dec_false Shared02.fact805) (dec_true Shared02.fact828) (dec_false Shared02.fact808) (dec_false Shared02.fact811) (dec_true Shared02.fact818) (dec_false Shared02.fact812) (dec_true Shared02.fact824) (dec_true Shared02.fact815) (dec_true fact1524) (dec_false Shared02.fact825) (dec_false Shared02.fact834) (dec_false Shared02.fact819) (dec_true fact1525) (dec_true Shared02.fact822) (dec_true Shared02.fact829) (dec_true Shared02.fact810)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1078 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7924080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared02.fact831, realises1078⟩
-- 00000000100111110001111: open-extension(sum(khalimsky-line, sum(two-chains-top-scott, nat-two-tops-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1091 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) := ⟨fact1526, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1091 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) = (fun i ↦ (7928064 : Nat).testBit i.val) :=
  Core.mk_realises 7928064 (dec_false fact1526) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_true fact1535) (dec_false fact1536) (dec_false fact1537) (dec_true fact1538) (dec_true fact1539) (dec_true fact1540) (dec_true fact1541) (dec_true fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_true fact1546) (dec_true fact1547) (dec_true fact1548) (dec_true fact1549)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1091 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7928064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))), inferInstance, fact1550, realises1091⟩
-- 00001110100111110001111: open-extension(sum(khalimsky-line, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1092 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1551, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1092 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (7928176 : Nat).testBit i.val) :=
  Core.mk_realises 7928176 (dec_false fact1551) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_true fact1556) (dec_true fact1557) (dec_true fact1558) (dec_false fact1559) (dec_true fact1560) (dec_false fact1561) (dec_false fact1562) (dec_true fact1563) (dec_true fact1564) (dec_true fact1565) (dec_true fact1566) (dec_true fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_true fact1571) (dec_true fact1572) (dec_true fact1573) (dec_true fact1574)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1092 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7928176 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1575, realises1092⟩
-- 00000000100111111001111: sum(two-chains-top-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1104 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨Shared03.fact1117, Shared03.fact1119, Shared03.fact1112, Shared03.fact1120, Shared03.fact1109, Shared03.fact1121, Shared03.fact1116, Shared03.fact1100, Shared03.fact1114, Shared03.fact1101, Shared03.fact1104, Shared03.fact1108, Shared03.fact1106, Shared03.fact1113, Shared03.fact1107, Shared03.fact1105, fact1576, Shared03.fact1122, Shared03.fact1110, fact1475, Shared03.fact1111, Shared03.fact1115, Shared03.fact1103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1104 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7993600 : Nat).testBit i.val) :=
  Core.mk_realises 7993600 (dec_false Shared03.fact1117) (dec_false Shared03.fact1119) (dec_false Shared03.fact1112) (dec_false Shared03.fact1120) (dec_false Shared03.fact1109) (dec_false Shared03.fact1121) (dec_false Shared03.fact1116) (dec_false Shared03.fact1100) (dec_true Shared03.fact1114) (dec_false Shared03.fact1101) (dec_false Shared03.fact1104) (dec_true Shared03.fact1108) (dec_true Shared03.fact1106) (dec_true Shared03.fact1113) (dec_true Shared03.fact1107) (dec_true Shared03.fact1105) (dec_true fact1576) (dec_false Shared03.fact1122) (dec_false Shared03.fact1110) (dec_true fact1475) (dec_true Shared03.fact1111) (dec_true Shared03.fact1115) (dec_true Shared03.fact1103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, Shared03.fact1118, realises1104⟩
-- 00001110100111111001111: two-chains-top-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1105 : (¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(T1Space TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(T2Space TopologyByExample.TwoChainsTopScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (CompactSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (PrespectralSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(Finite TopologyByExample.TwoChainsTopScottSpace)) ∧ (Countable TopologyByExample.TwoChainsTopScottSpace) ∧ (FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace) ∧ (SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace) ∧ (BaireSpace TopologyByExample.TwoChainsTopScottSpace) := ⟨Shared03.fact504, Shared00.fact832, Shared00.fact822, Shared00.fact834, Shared00.fact1026, Shared03.fact515, Shared03.fact514, Shared03.fact505, Shared03.fact1094, Shared03.fact509, Shared03.fact508, Shared03.fact523, Shared03.fact520, Shared03.fact513, Shared03.fact512, Shared03.fact1086, Shared03.fact511, Shared00.fact837, Shared00.fact821, fact639, Shared03.fact527, Shared03.fact526, Shared03.fact1102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1105 : Core.studyRow (TopologyByExample.TwoChainsTopScottSpace) = (fun i ↦ (7993712 : Nat).testBit i.val) :=
  Core.mk_realises 7993712 (dec_false Shared03.fact504) (dec_false Shared00.fact832) (dec_false Shared00.fact822) (dec_false Shared00.fact834) (dec_true Shared00.fact1026) (dec_true Shared03.fact515) (dec_true Shared03.fact514) (dec_false Shared03.fact505) (dec_true Shared03.fact1094) (dec_false Shared03.fact509) (dec_false Shared03.fact508) (dec_true Shared03.fact523) (dec_true Shared03.fact520) (dec_true Shared03.fact513) (dec_true Shared03.fact512) (dec_true Shared03.fact1086) (dec_true Shared03.fact511) (dec_false Shared00.fact837) (dec_false Shared00.fact821) (dec_true fact639) (dec_true Shared03.fact527) (dec_true Shared03.fact526) (dec_true Shared03.fact1102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TwoChainsTopScottSpace), inferInstance, Shared03.fact503, realises1105⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
