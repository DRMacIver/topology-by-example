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
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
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
public import TopologyByExample.Theorems.LinesWithOrigins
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
Generated witness proof shard 09 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))
private noncomputable abbrev sp1 := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private noncomputable abbrev sp3 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private noncomputable abbrev sp4 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp5 := (WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp6 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private noncomputable abbrev sp8 := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp9 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp10 := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp12 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp13 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp14 := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp15 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp16 := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp17 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp18 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp19 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp21 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp22 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp23 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp24 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp25 := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp26 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp27 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp28 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp29 := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp30 := (TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp31 := (TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp32 := (TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp33 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp34 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp35 := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp36 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp37 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp38 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp39 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp40 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp41 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp42 := (TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp43 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp44 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp45 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp46 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp48 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp49 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp50 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp51 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp52 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp53 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp54 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp55 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp56 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp57 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp58 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp59 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp60 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp61 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp62 := (TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp63 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp64 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp65 := (TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp66 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp67 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp68 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp69 := (TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp70 := (CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp71 := (TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp72 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp73 := TopologyByExample.ClosedExtension TopologyByExample.OmegaOne
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic27 _ _ _ Shared02.fact1149 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact1 : ¬(T1Space (sp9)) :=
  propLogic27 _ _ _ Shared01.fact1031 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic27 _ _ _ Shared01.fact1028 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact3 : ¬(T2Space (sp9)) :=
  propLogic27 _ _ _ Shared01.fact1032 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic27 _ _ _ Shared03.fact1168 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic27 _ _ _ Shared03.fact1202 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic27 _ _ _ Shared03.fact1203 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic27 _ _ _ Shared02.fact1133 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition8 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h21 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h22 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h21
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h22
  have h20 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h21
    let h_nonempty := h22
    exact (inferInstance))
  exact h20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition9 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := by
  have h24 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  exact h24
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h23 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h25 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic35 _ _ _ _ _ Shared03.fact642 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact11 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic30 _ _ _ fact10 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact12 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic30 _ _ _ fact11 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact13 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic27 _ _ _ Shared02.fact1136 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact14 : TopologyByExample.CSpace (sp55) :=
  propLogic6 _ _ _ Shared03.fact625 Shared03.fact376 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact15 : TopologyByExample.CSpace (sp32) :=
  propLogic32 _ _ _ Shared03.fact583 fact14 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact16 : TopologyByExample.CSpace (sp9) :=
  propLogic32 _ _ _ Shared02.fact1144 fact15 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact17 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic1 _ _ Shared03.fact377 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact18 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic6 _ _ _ Shared03.fact635 fact17 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact19 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic32 _ _ _ Shared03.fact122 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact20 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic32 _ _ _ Shared02.fact1146 fact19 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact21 : ¬(CompactSpace (sp9)) :=
  propLogic27 _ _ _ Shared02.fact1141 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact22 : LocallyCompactSpace (sp55) :=
  propLogic6 _ _ _ Shared03.fact634 Shared03.fact377 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact23 : LocallyCompactSpace (sp32) :=
  propLogic32 _ _ _ Shared03.fact121 fact22 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact24 : LocallyCompactSpace (sp9) :=
  propLogic32 _ _ _ Shared02.fact1145 fact23 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact25 : ¬(PrespectralSpace (sp9)) :=
  propLogic27 _ _ _ Shared02.fact1135 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact26 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic27 _ _ _ Shared03.fact105 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact27 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic30 _ _ _ fact26 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact28 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic27 _ _ _ Shared01.fact1029 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact29 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic27 _ _ _ Shared01.fact1033 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact30 : ¬(Finite (sp9)) :=
  propLogic27 _ _ _ Shared01.fact1027 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact31 : ¬(Countable (sp9)) :=
  propLogic27 _ _ _ Shared02.fact1132 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact32 : ¬(FirstCountableTopology (sp55)) :=
  have _h70 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  propLogic16 _ _ Shared03.fact373 («conditional_rule.product-first-countable-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact33 : ¬(FirstCountableTopology (sp32)) :=
  propLogic30 _ _ _ fact32 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact34 : ¬(FirstCountableTopology (sp9)) :=
  propLogic30 _ _ _ fact33 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact35 : ¬(SecondCountableTopology (sp55)) :=
  have _h77 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic16 _ _ Shared03.fact653 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact36 : ¬(SecondCountableTopology (sp32)) :=
  propLogic30 _ _ _ fact35 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact37 : ¬(SecondCountableTopology (sp9)) :=
  propLogic30 _ _ _ fact36 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact38 : ¬(BaireSpace (sp9)) :=
  propLogic27 _ _ _ Shared02.fact1138 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact39 : T0Space (sp55) :=
  propLogic6 _ _ _ Shared03.fact647 Shared03.fact391 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact40 : T0Space (sp32) :=
  propLogic32 _ _ _ Shared03.fact176 fact39 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact41 : T0Space (sp9) :=
  propLogic32 _ _ _ Shared03.fact1201 fact40 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition42 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h91 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h91
private theorem fact43 : ¬(TopologyByExample.TDSpace (sp68)) :=
  have _h92 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h93 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic37 _ _ _ Shared03.fact390 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact44 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic30 _ _ _ fact43 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact45 : ¬(T1Space (sp68)) :=
  have _h98 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h99 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic37 _ _ _ Shared03.fact392 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact46 : ¬(T1Space (sp43)) :=
  propLogic30 _ _ _ fact45 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact47 : ¬(TopologyByExample.KCSpace (sp68)) :=
  have _h104 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h105 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic69 _ _ _ Shared03.fact387 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact48 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic30 _ _ _ fact47 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact49 : ¬(T2Space (sp68)) :=
  have _h110 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h111 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic37 _ _ _ Shared03.fact393 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact50 : ¬(T2Space (sp43)) :=
  propLogic30 _ _ _ fact49 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact51 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic27 _ _ _ Shared03.fact1168 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact52 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic27 _ _ _ Shared03.fact1202 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact53 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic27 _ _ _ Shared03.fact1203 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact54 : ¬(AlexandrovDiscrete (sp68)) :=
  have _h122 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h123 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic37 _ _ _ Shared03.fact374 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact55 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic30 _ _ _ fact54 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact56 : TopologyByExample.CSpace (sp68) :=
  propLogic40 _ _ _ Shared03.fact583 Shared03.fact376 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact57 : TopologyByExample.DSpace (sp68) :=
  propLogic40 _ _ _ Shared03.fact586 Shared03.fact378 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact58 : TopologyByExample.ScottTopologySpace (sp68) :=
  propLogic13 _ _ _ fact56 fact57 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp68)))
private theorem fact59 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic32 _ _ _ Shared03.fact1180 fact58 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact60 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic27 _ _ _ Shared02.fact1136 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact61 : TopologyByExample.CSpace (sp43) :=
  propLogic32 _ _ _ Shared02.fact1144 fact56 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact62 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic40 _ _ _ Shared03.fact122 fact17 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact63 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic32 _ _ _ Shared02.fact1146 fact62 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact64 : ¬(CompactSpace (sp43)) :=
  propLogic27 _ _ _ Shared02.fact1141 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact65 : LocallyCompactSpace (sp68) :=
  propLogic40 _ _ _ Shared03.fact121 Shared03.fact377 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact66 : LocallyCompactSpace (sp43) :=
  propLogic32 _ _ _ Shared02.fact1145 fact65 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact67 : ¬(PrespectralSpace (sp43)) :=
  propLogic27 _ _ _ Shared02.fact1135 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact68 : ¬(TopologyByExample.CoherentSpace (sp68)) :=
  have _h152 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h153 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic38 _ _ _ _ _ Shared03.fact105 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact69 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic30 _ _ _ fact68 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact70 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  have _h158 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h159 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic39 _ _ _ Shared03.fact158 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact71 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic30 _ _ _ fact70 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact72 : ¬(ZeroDimensionalSpace (sp68)) :=
  have _h164 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h165 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic37 _ _ _ Shared03.fact395 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact73 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic30 _ _ _ fact72 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact74 : ¬(Finite (sp68)) :=
  have _h170 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h171 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic37 _ _ _ Shared03.fact386 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact75 : ¬(Finite (sp43)) :=
  propLogic30 _ _ _ fact74 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact76 : ¬(Countable (sp68)) :=
  have _h176 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h177 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic37 _ _ _ Shared03.fact385 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact77 : ¬(Countable (sp43)) :=
  propLogic30 _ _ _ fact76 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact78 : ¬(FirstCountableTopology (sp68)) :=
  have _h182 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  propLogic16 _ _ Shared03.fact373 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact79 : ¬(FirstCountableTopology (sp43)) :=
  propLogic30 _ _ _ fact78 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact80 : ¬(SecondCountableTopology (sp68)) :=
  have _h187 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  propLogic16 _ _ Shared03.fact389 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact81 : ¬(SecondCountableTopology (sp43)) :=
  propLogic30 _ _ _ fact80 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact82 : ¬(BaireSpace (sp43)) :=
  propLogic27 _ _ _ Shared02.fact1138 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact83 : T0Space (sp68) :=
  propLogic40 _ _ _ Shared03.fact176 Shared03.fact391 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact84 : T0Space (sp43) :=
  propLogic32 _ _ _ Shared03.fact1201 fact83 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact85 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic31 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition86 : Nonempty TopologyByExample.RealScottSpace := by
  have h200 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition87 : Nonempty (sp9) := by
  have h201 : Nonempty TopologyByExample.RealScottSpace := condition86
  let : Nonempty TopologyByExample.RealScottSpace := h201
  have h199 : Nonempty (sp9) := inferInstance
  exact h199
private theorem fact88 : ¬(T1Space (sp3)) :=
  have _h202 : Nonempty (sp9) := condition87
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp9)))
private theorem fact89 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h205 : Nonempty (sp9) := condition87
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp9)))
private theorem fact90 : ¬(T2Space (sp3)) :=
  have _h208 : Nonempty (sp9) := condition87
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp9)))
private theorem fact91 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic31 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp9)))
private theorem fact92 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic31 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp9)))
private theorem fact93 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic31 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp9)))
private theorem fact94 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic31 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp9)))
private theorem fact95 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic31 _ _ fact12 («conditional_rule.open-extension-scott» (X := (sp9)))
private theorem fact96 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic31 _ _ fact13 («conditional_rule.open-extension-b-space» (X := (sp9)))
private theorem fact97 : TopologyByExample.CSpace (sp3) :=
  propLogic33 _ _ fact16 («conditional_rule.open-extension-c-space» (X := (sp9)))
private theorem fact98 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic33 _ _ fact20 («conditional_rule.open-extension-core-compact» (X := (sp9)))
private theorem fact99 : CompactSpace (sp3) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp9)))
private theorem fact100 : LocallyCompactSpace (sp3) :=
  propLogic33 _ _ fact24 («conditional_rule.open-extension-locally-compact» (X := (sp9)))
private theorem fact101 : ¬(PrespectralSpace (sp3)) :=
  propLogic31 _ _ fact25 («conditional_rule.open-extension-compact-open-basis» (X := (sp9)))
private theorem fact102 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic31 _ _ fact27 («conditional_rule.open-extension-coherent» (X := (sp9)))
private theorem fact103 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic31 _ _ fact28 («conditional_rule.open-extension-noetherian» (X := (sp9)))
private theorem fact104 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h237 : Nonempty (sp9) := condition87
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp9)))
private theorem fact105 : ¬(Finite (sp3)) :=
  propLogic31 _ _ fact30 («conditional_rule.open-extension-finite» (X := (sp9)))
private theorem fact106 : ¬(Countable (sp3)) :=
  propLogic31 _ _ fact31 («conditional_rule.open-extension-countable» (X := (sp9)))
private theorem fact107 : ¬(FirstCountableTopology (sp3)) :=
  propLogic31 _ _ fact34 («conditional_rule.open-extension-first-countable» (X := (sp9)))
private theorem fact108 : ¬(SecondCountableTopology (sp3)) :=
  propLogic31 _ _ fact37 («conditional_rule.open-extension-second-countable» (X := (sp9)))
private theorem fact109 : ¬(BaireSpace (sp3)) :=
  propLogic31 _ _ fact38 («conditional_rule.open-extension-baire» (X := (sp9)))
private theorem fact110 : T0Space (sp3) :=
  propLogic33 _ _ fact41 («conditional_rule.open-extension-t0» (X := (sp9)))
private theorem fact111 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic31 _ _ fact44 («conditional_rule.open-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition112 : Nonempty (sp43) := by
  have h255 : Nonempty TopologyByExample.RealScottSpace := condition86
  let : Nonempty TopologyByExample.RealScottSpace := h255
  have h254 : Nonempty (sp43) := inferInstance
  exact h254
private theorem fact113 : ¬(T1Space (sp24)) :=
  have _h256 : Nonempty (sp43) := condition112
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp43)))
private theorem fact114 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h259 : Nonempty (sp43) := condition112
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp43)))
private theorem fact115 : ¬(T2Space (sp24)) :=
  have _h262 : Nonempty (sp43) := condition112
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp43)))
private theorem fact116 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic31 _ _ fact51 («conditional_rule.open-extension-d-space» (X := (sp43)))
private theorem fact117 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic31 _ _ fact52 («conditional_rule.open-extension-well-filtered» (X := (sp43)))
private theorem fact118 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic31 _ _ fact53 («conditional_rule.open-extension-sober» (X := (sp43)))
private theorem fact119 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic31 _ _ fact55 («conditional_rule.open-extension-alexandrov» (X := (sp43)))
private theorem fact120 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic33 _ _ fact59 («conditional_rule.open-extension-scott» (X := (sp43)))
private theorem fact121 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic31 _ _ fact60 («conditional_rule.open-extension-b-space» (X := (sp43)))
private theorem fact122 : TopologyByExample.CSpace (sp24) :=
  propLogic33 _ _ fact61 («conditional_rule.open-extension-c-space» (X := (sp43)))
private theorem fact123 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic33 _ _ fact63 («conditional_rule.open-extension-core-compact» (X := (sp43)))
private theorem fact124 : CompactSpace (sp24) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp43)))
private theorem fact125 : LocallyCompactSpace (sp24) :=
  propLogic33 _ _ fact66 («conditional_rule.open-extension-locally-compact» (X := (sp43)))
private theorem fact126 : ¬(PrespectralSpace (sp24)) :=
  propLogic31 _ _ fact67 («conditional_rule.open-extension-compact-open-basis» (X := (sp43)))
private theorem fact127 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic31 _ _ fact69 («conditional_rule.open-extension-coherent» (X := (sp43)))
private theorem fact128 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic31 _ _ fact71 («conditional_rule.open-extension-noetherian» (X := (sp43)))
private theorem fact129 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h291 : Nonempty (sp43) := condition112
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact130 : ¬(Finite (sp24)) :=
  propLogic31 _ _ fact75 («conditional_rule.open-extension-finite» (X := (sp43)))
private theorem fact131 : ¬(Countable (sp24)) :=
  propLogic31 _ _ fact77 («conditional_rule.open-extension-countable» (X := (sp43)))
private theorem fact132 : ¬(FirstCountableTopology (sp24)) :=
  propLogic31 _ _ fact79 («conditional_rule.open-extension-first-countable» (X := (sp43)))
private theorem fact133 : ¬(SecondCountableTopology (sp24)) :=
  propLogic31 _ _ fact81 («conditional_rule.open-extension-second-countable» (X := (sp43)))
private theorem fact134 : ¬(BaireSpace (sp24)) :=
  propLogic31 _ _ fact82 («conditional_rule.open-extension-baire» (X := (sp43)))
private theorem fact135 : T0Space (sp24) :=
  propLogic33 _ _ fact84 («conditional_rule.open-extension-t0» (X := (sp43)))
private theorem fact136 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic37 _ _ _ Shared02.fact776 («conditional_rule.sum-t-d» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact137 : ¬(T1Space (sp25)) :=
  propLogic37 _ _ _ Shared02.fact778 («conditional_rule.sum-t1» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact138 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic37 _ _ _ Shared02.fact769 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact139 : ¬(T2Space (sp25)) :=
  propLogic37 _ _ _ Shared02.fact779 («conditional_rule.sum-t2» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact140 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic37 _ _ _ Shared02.fact766 («conditional_rule.sum-d-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact141 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic37 _ _ _ Shared02.fact780 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact142 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic37 _ _ _ Shared02.fact775 («conditional_rule.sum-sober» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact143 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic37 _ _ _ Shared02.fact755 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact144 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic37 _ _ _ Shared02.fact772 («conditional_rule.sum-scott» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact145 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic37 _ _ _ Shared02.fact756 («conditional_rule.sum-b-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact146 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic37 _ _ _ Shared02.fact758 («conditional_rule.sum-c-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact147 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic54 _ _ _ Shared00.fact995 Shared02.fact763 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact148 : ¬(CompactSpace (sp25)) :=
  propLogic39 _ _ _ Shared00.fact983 («conditional_rule.sum-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact149 : LocallyCompactSpace (sp25) :=
  propLogic54 _ _ _ Shared00.fact999 Shared02.fact770 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact150 : PrespectralSpace (sp25) :=
  propLogic54 _ _ _ Shared00.fact993 Shared02.fact762 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact151 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic39 _ _ _ Shared00.fact981 («conditional_rule.sum-coherent» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact152 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic39 _ _ _ Shared00.fact1000 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact153 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic37 _ _ _ Shared02.fact781 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact154 : ¬(Finite (sp25)) :=
  propLogic37 _ _ _ Shared02.fact767 («conditional_rule.sum-finite» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact155 : ¬(Countable (sp25)) :=
  propLogic37 _ _ _ Shared02.fact765 («conditional_rule.sum-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact156 : ¬(FirstCountableTopology (sp25)) :=
  propLogic37 _ _ _ Shared02.fact768 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact157 : ¬(SecondCountableTopology (sp25)) :=
  propLogic37 _ _ _ Shared02.fact774 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact158 : ¬(BaireSpace (sp25)) :=
  propLogic37 _ _ _ Shared02.fact757 («conditional_rule.sum-baire» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact159 : T0Space (sp25) :=
  propLogic54 _ _ _ Shared00.fact1002 Shared02.fact777 («conditional_rule.sum-t0» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact160 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic29 _ _ _ Shared00.fact895 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact161 : ¬(T1Space (sp29)) :=
  propLogic29 _ _ _ Shared00.fact898 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact162 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic29 _ _ _ Shared00.fact889 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact163 : ¬(T2Space (sp29)) :=
  propLogic29 _ _ _ Shared00.fact900 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact164 : TopologyByExample.DSpace (sp29) :=
  propLogic53 _ _ _ Shared00.fact884 Shared00.fact998 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact165 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic29 _ _ _ Shared00.fact901 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact166 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic29 _ _ _ Shared00.fact894 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact167 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic29 _ _ _ Shared00.fact871 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact168 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic29 _ _ _ Shared00.fact891 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact169 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic29 _ _ _ Shared00.fact872 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact170 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic29 _ _ _ Shared00.fact874 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact171 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic53 _ _ _ Shared00.fact881 Shared00.fact995 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact172 : ¬(CompactSpace (sp29)) :=
  propLogic34 _ _ _ Shared00.fact983 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact173 : LocallyCompactSpace (sp29) :=
  propLogic53 _ _ _ Shared00.fact890 Shared00.fact999 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact174 : PrespectralSpace (sp29) :=
  propLogic53 _ _ _ Shared00.fact880 Shared00.fact993 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact175 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic34 _ _ _ Shared00.fact981 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact176 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic34 _ _ _ Shared00.fact1000 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact177 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic29 _ _ _ Shared00.fact904 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact178 : ¬(Finite (sp29)) :=
  propLogic29 _ _ _ Shared00.fact885 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact179 : ¬(Countable (sp29)) :=
  propLogic29 _ _ _ Shared00.fact883 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact180 : ¬(FirstCountableTopology (sp29)) :=
  propLogic29 _ _ _ Shared00.fact887 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact181 : ¬(SecondCountableTopology (sp29)) :=
  propLogic29 _ _ _ Shared00.fact893 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact182 : ¬(BaireSpace (sp29)) :=
  propLogic29 _ _ _ Shared00.fact873 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact183 : T0Space (sp29) :=
  propLogic53 _ _ _ Shared00.fact896 Shared00.fact1002 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact184 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic39 _ _ _ fact43 («conditional_rule.sum-t-d» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact185 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic30 _ _ _ fact184 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact186 : ¬(T1Space (sp10)) :=
  propLogic37 _ _ _ Shared01.fact766 («conditional_rule.sum-t1» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact187 : ¬(T1Space (sp5)) :=
  propLogic30 _ _ _ fact186 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact188 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic37 _ _ _ Shared01.fact754 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact189 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic30 _ _ _ fact188 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact190 : ¬(T2Space (sp10)) :=
  propLogic37 _ _ _ Shared01.fact768 («conditional_rule.sum-t2» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact191 : ¬(T2Space (sp5)) :=
  propLogic30 _ _ _ fact190 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact192 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic37 _ _ _ Shared01.fact744 («conditional_rule.sum-d-space» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact193 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic30 _ _ _ fact192 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact194 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic37 _ _ _ Shared01.fact769 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact195 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic30 _ _ _ fact194 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact196 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic37 _ _ _ Shared01.fact760 («conditional_rule.sum-sober» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact197 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic30 _ _ _ fact196 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact198 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic39 _ _ _ fact54 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact199 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic30 _ _ _ fact198 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact200 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic37 _ _ _ Shared01.fact756 («conditional_rule.sum-scott» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact201 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic30 _ _ _ fact200 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact202 : TopologyByExample.BSpace (sp68) :=
  propLogic40 _ _ _ Shared03.fact581 Shared03.fact375 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact203 : TopologyByExample.BSpace (sp10) :=
  propLogic54 _ _ _ fact202 Shared01.fact720 («conditional_rule.sum-b-space» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact204 : TopologyByExample.BSpace (sp5) :=
  propLogic32 _ _ _ Shared03.fact1185 fact203 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact205 : TopologyByExample.CSpace (sp10) :=
  propLogic54 _ _ _ fact56 Shared01.fact726 («conditional_rule.sum-c-space» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact206 : TopologyByExample.CSpace (sp5) :=
  propLogic32 _ _ _ Shared03.fact1186 fact205 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact207 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic54 _ _ _ fact62 Shared01.fact739 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact208 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic32 _ _ _ Shared01.fact937 fact207 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact209 : ¬(CompactSpace (sp5)) :=
  propLogic27 _ _ _ Shared01.fact930 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact210 : LocallyCompactSpace (sp10) :=
  propLogic54 _ _ _ fact65 Shared01.fact755 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact211 : LocallyCompactSpace (sp5) :=
  propLogic32 _ _ _ Shared01.fact925 fact210 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact212 : PrespectralSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic0 _ _ Shared03.fact375 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact213 : PrespectralSpace (sp68) :=
  propLogic40 _ _ _ Shared03.fact584 fact212 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact214 : PrespectralSpace (sp10) :=
  propLogic54 _ _ _ fact213 Shared01.fact736 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact215 : PrespectralSpace (sp5) :=
  propLogic32 _ _ _ Shared01.fact933 fact214 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact216 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic39 _ _ _ fact68 («conditional_rule.sum-coherent» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact217 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic30 _ _ _ fact216 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact218 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic27 _ _ _ Shared01.fact944 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact219 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic37 _ _ _ Shared01.fact776 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact220 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic30 _ _ _ fact219 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact221 : ¬(Finite (sp5)) :=
  propLogic27 _ _ _ Shared01.fact929 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact222 : ¬(Countable (sp5)) :=
  propLogic27 _ _ _ Shared03.fact1196 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact223 : ¬(FirstCountableTopology (sp10)) :=
  propLogic39 _ _ _ fact78 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact224 : ¬(FirstCountableTopology (sp5)) :=
  propLogic30 _ _ _ fact223 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact225 : ¬(SecondCountableTopology (sp5)) :=
  propLogic27 _ _ _ Shared03.fact1197 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact226 : ¬(BaireSpace (sp10)) :=
  propLogic37 _ _ _ Shared01.fact723 («conditional_rule.sum-baire» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact227 : ¬(BaireSpace (sp5)) :=
  propLogic30 _ _ _ fact226 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact228 : T0Space (sp10) :=
  propLogic54 _ _ _ fact83 Shared01.fact764 («conditional_rule.sum-t0» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact229 : T0Space (sp5) :=
  propLogic32 _ _ _ Shared03.fact1206 fact228 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp10)))
private theorem fact230 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic37 _ _ _ fact43 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact231 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic30 _ _ _ fact230 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact232 : ¬(T1Space (sp44)) :=
  propLogic39 _ _ _ Shared03.fact730 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact233 : ¬(T1Space (sp27)) :=
  propLogic30 _ _ _ fact232 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact234 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic39 _ _ _ Shared03.fact885 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact235 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic30 _ _ _ fact234 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact236 : ¬(T2Space (sp44)) :=
  propLogic39 _ _ _ Shared03.fact901 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact237 : ¬(T2Space (sp27)) :=
  propLogic30 _ _ _ fact236 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact238 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic39 _ _ _ Shared03.fact141 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact239 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic30 _ _ _ fact238 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact240 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic39 _ _ _ Shared03.fact894 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact241 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic30 _ _ _ fact240 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact242 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic39 _ _ _ Shared03.fact895 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact243 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic30 _ _ _ fact242 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact244 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic37 _ _ _ fact54 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact245 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic30 _ _ _ fact244 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact246 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic54 _ _ _ Shared03.fact989 fact58 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact247 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic32 _ _ _ Shared02.fact1204 fact246 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact248 : TopologyByExample.BSpace (sp44) :=
  propLogic54 _ _ _ Shared03.fact1121 fact202 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact249 : TopologyByExample.BSpace (sp27) :=
  propLogic32 _ _ _ Shared03.fact1185 fact248 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact250 : TopologyByExample.CSpace (sp44) :=
  propLogic54 _ _ _ Shared03.fact1124 fact56 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact251 : TopologyByExample.CSpace (sp27) :=
  propLogic32 _ _ _ Shared03.fact1186 fact250 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact252 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic54 _ _ _ Shared03.fact130 fact62 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact253 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic32 _ _ _ Shared01.fact937 fact252 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact254 : ¬(CompactSpace (sp27)) :=
  propLogic27 _ _ _ Shared01.fact930 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact255 : LocallyCompactSpace (sp44) :=
  propLogic54 _ _ _ Shared03.fact129 fact65 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact256 : LocallyCompactSpace (sp27) :=
  propLogic32 _ _ _ Shared01.fact925 fact255 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact257 : PrespectralSpace (sp44) :=
  propLogic54 _ _ _ Shared03.fact704 fact213 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact258 : PrespectralSpace (sp27) :=
  propLogic32 _ _ _ Shared01.fact933 fact257 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact259 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic37 _ _ _ fact68 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact260 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic30 _ _ _ fact259 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact261 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic27 _ _ _ Shared01.fact944 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact262 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic39 _ _ _ Shared03.fact905 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact263 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic30 _ _ _ fact262 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact264 : ¬(Finite (sp27)) :=
  propLogic27 _ _ _ Shared01.fact929 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact265 : ¬(Countable (sp27)) :=
  propLogic27 _ _ _ Shared03.fact1196 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact266 : ¬(FirstCountableTopology (sp44)) :=
  propLogic37 _ _ _ fact78 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact267 : ¬(FirstCountableTopology (sp27)) :=
  propLogic30 _ _ _ fact266 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact268 : ¬(SecondCountableTopology (sp27)) :=
  propLogic27 _ _ _ Shared03.fact1197 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact269 : ¬(BaireSpace (sp44)) :=
  propLogic39 _ _ _ Shared03.fact695 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact270 : ¬(BaireSpace (sp27)) :=
  propLogic30 _ _ _ fact269 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact271 : T0Space (sp44) :=
  propLogic54 _ _ _ Shared03.fact179 fact83 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact272 : T0Space (sp27) :=
  propLogic32 _ _ _ Shared03.fact1206 fact271 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact273 : CompactSpace (sp68) :=
  propLogic40 _ _ _ Shared03.fact111 Shared03.fact384 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact274 : CompactSpace (sp10) :=
  propLogic54 _ _ _ fact273 Shared01.fact733 («conditional_rule.sum-compact» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact275 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic39 _ _ _ fact70 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact276 : ¬(Finite (sp10)) :=
  propLogic37 _ _ _ Shared01.fact747 («conditional_rule.sum-finite» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact277 : ¬(Countable (sp10)) :=
  propLogic37 _ _ _ Shared01.fact742 («conditional_rule.sum-countable» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact278 : ¬(SecondCountableTopology (sp10)) :=
  propLogic37 _ _ _ Shared01.fact758 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact279 : CompactSpace (sp44) :=
  propLogic54 _ _ _ Shared03.fact116 fact273 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact280 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic37 _ _ _ fact70 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact281 : ¬(Finite (sp44)) :=
  propLogic39 _ _ _ Shared03.fact880 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact282 : ¬(Countable (sp44)) :=
  propLogic37 _ _ _ fact76 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact283 : ¬(SecondCountableTopology (sp44)) :=
  propLogic37 _ _ _ fact80 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact284 : ¬(TopologyByExample.TDSpace (sp55)) :=
  have _h603 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h604 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic34 _ _ _ Shared03.fact390 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact285 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic30 _ _ _ fact284 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact286 : ¬(T1Space (sp55)) :=
  have _h609 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h610 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic29 _ _ _ Shared03.fact659 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact287 : ¬(T1Space (sp30)) :=
  propLogic30 _ _ _ fact286 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact288 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h615 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h616 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic58 _ _ _ Shared03.fact649 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact289 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic30 _ _ _ fact288 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact290 : ¬(T2Space (sp55)) :=
  have _h621 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h622 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic29 _ _ _ Shared03.fact661 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact291 : ¬(T2Space (sp30)) :=
  propLogic30 _ _ _ fact290 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact292 : ¬(TopologyByExample.DSpace (sp55)) :=
  have _h627 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h628 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic29 _ _ _ Shared03.fact640 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact293 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic30 _ _ _ fact292 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact294 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  have _h633 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h634 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic35 _ _ _ _ _ Shared03.fact648 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact295 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic30 _ _ _ fact294 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact296 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  have _h639 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h640 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic29 _ _ _ Shared03.fact655 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact297 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic30 _ _ _ fact296 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact298 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h645 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h646 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic34 _ _ _ Shared03.fact374 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact299 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic30 _ _ _ fact298 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact300 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic30 _ _ _ fact10 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact301 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic27 _ _ _ Shared02.fact1136 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact302 : TopologyByExample.CSpace (sp30) :=
  propLogic32 _ _ _ Shared02.fact1144 fact14 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact303 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic32 _ _ _ Shared02.fact1146 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact304 : ¬(CompactSpace (sp30)) :=
  propLogic27 _ _ _ Shared02.fact1141 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact305 : LocallyCompactSpace (sp30) :=
  propLogic32 _ _ _ Shared02.fact1145 fact22 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact306 : ¬(PrespectralSpace (sp30)) :=
  propLogic27 _ _ _ Shared02.fact1135 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact307 : TopologicalSpace.NoetherianSpace (sp55) :=
  propLogic6 _ _ _ Shared03.fact627 Shared03.fact382 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact308 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic1 _ _ fact307 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp55)))
private theorem fact309 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic32 _ _ _ Shared02.fact534 fact308 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact310 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic27 _ _ _ Shared01.fact1029 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact311 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h673 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h674 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic29 _ _ _ Shared03.fact669 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact312 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic30 _ _ _ fact311 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact313 : ¬(Finite (sp55)) :=
  have _h679 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h680 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic29 _ _ _ Shared03.fact643 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact314 : ¬(Finite (sp30)) :=
  propLogic30 _ _ _ fact313 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact315 : ¬(Countable (sp55)) :=
  have _h685 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h686 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic29 _ _ _ Shared03.fact638 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact316 : ¬(Countable (sp30)) :=
  propLogic30 _ _ _ fact315 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact317 : ¬(FirstCountableTopology (sp30)) :=
  propLogic30 _ _ _ fact32 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact318 : ¬(SecondCountableTopology (sp30)) :=
  propLogic30 _ _ _ fact35 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact319 : ¬(BaireSpace (sp30)) :=
  propLogic27 _ _ _ Shared02.fact1138 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact320 : T0Space (sp30) :=
  propLogic32 _ _ _ Shared03.fact1201 fact39 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp55)))
private theorem fact321 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic37 _ _ _ Shared03.fact390 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact322 : ¬(T1Space (sp66)) :=
  propLogic37 _ _ _ Shared03.fact392 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact323 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic37 _ _ _ Shared03.fact387 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact324 : ¬(T2Space (sp66)) :=
  propLogic37 _ _ _ Shared03.fact393 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact325 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic39 _ _ _ Shared03.fact1168 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact326 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic39 _ _ _ Shared03.fact1202 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact327 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic39 _ _ _ Shared03.fact1203 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact328 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic37 _ _ _ Shared03.fact374 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact329 : TopologyByExample.ScottTopologySpace (sp66) :=
  propLogic54 _ _ _ Shared03.fact1180 Shared03.fact388 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact330 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic39 _ _ _ Shared02.fact1136 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact331 : TopologyByExample.CSpace (sp66) :=
  propLogic54 _ _ _ Shared02.fact1144 Shared03.fact376 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact332 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic54 _ _ _ Shared02.fact1146 fact17 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact333 : ¬(CompactSpace (sp66)) :=
  propLogic39 _ _ _ Shared02.fact1141 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact334 : LocallyCompactSpace (sp66) :=
  propLogic54 _ _ _ Shared02.fact1145 Shared03.fact377 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact335 : ¬(PrespectralSpace (sp66)) :=
  propLogic39 _ _ _ Shared02.fact1135 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact336 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic54 _ _ _ Shared02.fact534 Shared03.fact383 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact337 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic39 _ _ _ Shared01.fact1029 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact338 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic37 _ _ _ Shared03.fact395 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact339 : ¬(Finite (sp66)) :=
  propLogic37 _ _ _ Shared03.fact386 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact340 : ¬(Countable (sp66)) :=
  propLogic37 _ _ _ Shared03.fact385 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact341 : ¬(FirstCountableTopology (sp66)) :=
  propLogic37 _ _ _ Shared03.fact373 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact342 : ¬(SecondCountableTopology (sp66)) :=
  propLogic37 _ _ _ Shared03.fact389 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact343 : ¬(BaireSpace (sp66)) :=
  propLogic39 _ _ _ Shared02.fact1138 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact344 : T0Space (sp66) :=
  propLogic54 _ _ _ Shared03.fact1201 Shared03.fact391 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact345 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic31 _ _ fact285 («conditional_rule.open-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition346 : Nonempty (sp30) := by
  have h749 : Nonempty TopologyByExample.RealScottSpace := condition86
  let : Nonempty TopologyByExample.RealScottSpace := h749
  have h748 : Nonempty (sp30) := inferInstance
  exact h748
private theorem fact347 : ¬(T1Space (sp13)) :=
  have _h750 : Nonempty (sp30) := condition346
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp30)))
private theorem fact348 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h753 : Nonempty (sp30) := condition346
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp30)))
private theorem fact349 : ¬(T2Space (sp13)) :=
  have _h756 : Nonempty (sp30) := condition346
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp30)))
private theorem fact350 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic31 _ _ fact293 («conditional_rule.open-extension-d-space» (X := (sp30)))
private theorem fact351 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic31 _ _ fact295 («conditional_rule.open-extension-well-filtered» (X := (sp30)))
private theorem fact352 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic31 _ _ fact297 («conditional_rule.open-extension-sober» (X := (sp30)))
private theorem fact353 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic31 _ _ fact299 («conditional_rule.open-extension-alexandrov» (X := (sp30)))
private theorem fact354 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic31 _ _ fact300 («conditional_rule.open-extension-scott» (X := (sp30)))
private theorem fact355 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic31 _ _ fact301 («conditional_rule.open-extension-b-space» (X := (sp30)))
private theorem fact356 : TopologyByExample.CSpace (sp13) :=
  propLogic33 _ _ fact302 («conditional_rule.open-extension-c-space» (X := (sp30)))
private theorem fact357 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic33 _ _ fact303 («conditional_rule.open-extension-core-compact» (X := (sp30)))
private theorem fact358 : CompactSpace (sp13) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp30)))
private theorem fact359 : LocallyCompactSpace (sp13) :=
  propLogic33 _ _ fact305 («conditional_rule.open-extension-locally-compact» (X := (sp30)))
private theorem fact360 : ¬(PrespectralSpace (sp13)) :=
  propLogic31 _ _ fact306 («conditional_rule.open-extension-compact-open-basis» (X := (sp30)))
private theorem fact361 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic33 _ _ fact309 («conditional_rule.open-extension-coherent» (X := (sp30)))
private theorem fact362 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic31 _ _ fact310 («conditional_rule.open-extension-noetherian» (X := (sp30)))
private theorem fact363 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h785 : Nonempty (sp30) := condition346
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact364 : ¬(Finite (sp13)) :=
  propLogic31 _ _ fact314 («conditional_rule.open-extension-finite» (X := (sp30)))
private theorem fact365 : ¬(Countable (sp13)) :=
  propLogic31 _ _ fact316 («conditional_rule.open-extension-countable» (X := (sp30)))
private theorem fact366 : ¬(FirstCountableTopology (sp13)) :=
  propLogic31 _ _ fact317 («conditional_rule.open-extension-first-countable» (X := (sp30)))
private theorem fact367 : ¬(SecondCountableTopology (sp13)) :=
  propLogic31 _ _ fact318 («conditional_rule.open-extension-second-countable» (X := (sp30)))
private theorem fact368 : ¬(BaireSpace (sp13)) :=
  propLogic31 _ _ fact319 («conditional_rule.open-extension-baire» (X := (sp30)))
private theorem fact369 : T0Space (sp13) :=
  propLogic33 _ _ fact320 («conditional_rule.open-extension-t0» (X := (sp30)))
private theorem fact370 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic31 _ _ fact321 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition371 : Nonempty (sp66) := by
  have h803 : Nonempty TopologyByExample.RealScottSpace := condition86
  let : Nonempty TopologyByExample.RealScottSpace := h803
  have h802 : Nonempty (sp66) := inferInstance
  exact h802
private theorem fact372 : ¬(T1Space (sp47)) :=
  have _h804 : Nonempty (sp66) := condition371
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact373 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h807 : Nonempty (sp66) := condition371
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact374 : ¬(T2Space (sp47)) :=
  have _h810 : Nonempty (sp66) := condition371
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact375 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic31 _ _ fact325 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact376 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic31 _ _ fact326 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact377 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic31 _ _ fact327 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact378 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic31 _ _ fact328 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact379 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic33 _ _ fact329 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact380 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic31 _ _ fact330 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact381 : TopologyByExample.CSpace (sp47) :=
  propLogic33 _ _ fact331 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact382 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic33 _ _ fact332 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact383 : CompactSpace (sp47) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact384 : LocallyCompactSpace (sp47) :=
  propLogic33 _ _ fact334 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact385 : ¬(PrespectralSpace (sp47)) :=
  propLogic31 _ _ fact335 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact386 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic33 _ _ fact336 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact387 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic31 _ _ fact337 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact388 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h839 : Nonempty (sp66) := condition371
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact389 : ¬(Finite (sp47)) :=
  propLogic31 _ _ fact339 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact390 : ¬(Countable (sp47)) :=
  propLogic31 _ _ fact340 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact391 : ¬(FirstCountableTopology (sp47)) :=
  propLogic31 _ _ fact341 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact392 : ¬(SecondCountableTopology (sp47)) :=
  propLogic31 _ _ fact342 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact393 : ¬(BaireSpace (sp47)) :=
  propLogic31 _ _ fact343 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact394 : T0Space (sp47) :=
  propLogic33 _ _ fact344 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact395 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic30 _ _ _ Shared02.fact776 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact396 : ¬(T1Space (sp53)) :=
  propLogic30 _ _ _ Shared02.fact778 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact397 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic30 _ _ _ Shared02.fact769 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact398 : ¬(T2Space (sp53)) :=
  propLogic30 _ _ _ Shared02.fact779 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact399 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic30 _ _ _ Shared02.fact766 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact400 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic30 _ _ _ Shared02.fact780 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact401 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic30 _ _ _ Shared02.fact775 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact402 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic27 _ _ _ Shared02.fact425 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact403 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic27 _ _ _ Shared02.fact448 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact404 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic27 _ _ _ Shared02.fact428 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact405 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic27 _ _ _ Shared02.fact427 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact406 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic32 _ _ _ Shared02.fact440 Shared02.fact763 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact407 : ¬(CompactSpace (sp53)) :=
  propLogic27 _ _ _ Shared02.fact433 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact408 : LocallyCompactSpace (sp53) :=
  propLogic32 _ _ _ Shared02.fact438 Shared02.fact770 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact409 : PrespectralSpace (sp53) :=
  propLogic32 _ _ _ Shared02.fact439 Shared02.fact762 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact410 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic32 _ _ _ Shared02.fact432 Shared02.fact760 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact411 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic27 _ _ _ Shared02.fact447 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact412 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic30 _ _ _ Shared02.fact781 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact413 : ¬(Finite (sp53)) :=
  propLogic27 _ _ _ Shared02.fact445 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact414 : ¬(Countable (sp53)) :=
  propLogic27 _ _ _ Shared02.fact443 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact415 : ¬(FirstCountableTopology (sp53)) :=
  propLogic30 _ _ _ Shared02.fact768 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact416 : ¬(SecondCountableTopology (sp53)) :=
  propLogic27 _ _ _ Shared02.fact449 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact417 : ¬(BaireSpace (sp53)) :=
  propLogic30 _ _ _ Shared02.fact757 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact418 : T0Space (sp53) :=
  propLogic32 _ _ _ Shared02.fact451 Shared02.fact777 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact419 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic30 _ _ _ Shared00.fact895 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact420 : ¬(T1Space (sp57)) :=
  propLogic30 _ _ _ Shared00.fact898 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact421 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic30 _ _ _ Shared00.fact889 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact422 : ¬(T2Space (sp57)) :=
  propLogic30 _ _ _ Shared00.fact900 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact423 : TopologyByExample.DSpace (sp57) :=
  propLogic32 _ _ _ Shared02.fact444 Shared00.fact884 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact424 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic30 _ _ _ Shared00.fact901 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact425 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic30 _ _ _ Shared00.fact894 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact426 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic27 _ _ _ Shared02.fact425 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact427 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic27 _ _ _ Shared02.fact448 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact428 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic27 _ _ _ Shared02.fact428 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact429 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic27 _ _ _ Shared02.fact427 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact430 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic32 _ _ _ Shared02.fact440 Shared00.fact881 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact431 : ¬(CompactSpace (sp57)) :=
  propLogic27 _ _ _ Shared02.fact433 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact432 : LocallyCompactSpace (sp57) :=
  propLogic32 _ _ _ Shared02.fact438 Shared00.fact890 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact433 : PrespectralSpace (sp57) :=
  propLogic32 _ _ _ Shared02.fact439 Shared00.fact880 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact434 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic32 _ _ _ Shared02.fact432 Shared00.fact876 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact435 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic27 _ _ _ Shared02.fact447 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact436 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic30 _ _ _ Shared00.fact904 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact437 : ¬(Finite (sp57)) :=
  propLogic27 _ _ _ Shared02.fact445 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact438 : ¬(Countable (sp57)) :=
  propLogic27 _ _ _ Shared02.fact443 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact439 : ¬(FirstCountableTopology (sp57)) :=
  propLogic30 _ _ _ Shared00.fact887 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact440 : ¬(SecondCountableTopology (sp57)) :=
  propLogic27 _ _ _ Shared02.fact449 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact441 : ¬(BaireSpace (sp57)) :=
  propLogic30 _ _ _ Shared00.fact873 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact442 : T0Space (sp57) :=
  propLogic32 _ _ _ Shared02.fact451 Shared00.fact896 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact443 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic30 _ _ _ fact284 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact444 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic30 _ _ _ fact443 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact445 : ¬(T1Space (sp31)) :=
  propLogic27 _ _ _ Shared03.fact730 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact446 : ¬(T1Space (sp17)) :=
  propLogic30 _ _ _ fact445 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact447 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic27 _ _ _ Shared03.fact885 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact448 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic30 _ _ _ fact447 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact449 : ¬(T2Space (sp31)) :=
  propLogic27 _ _ _ Shared03.fact901 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact450 : ¬(T2Space (sp17)) :=
  propLogic30 _ _ _ fact449 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact451 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic27 _ _ _ Shared03.fact141 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact452 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic30 _ _ _ fact451 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact453 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic27 _ _ _ Shared03.fact894 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact454 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic30 _ _ _ fact453 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact455 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic27 _ _ _ Shared03.fact895 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact456 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic30 _ _ _ fact455 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact457 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic30 _ _ _ fact298 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact458 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic30 _ _ _ fact457 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact459 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic30 _ _ _ fact10 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact460 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic30 _ _ _ fact459 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact461 : TopologyByExample.BSpace (sp55) :=
  propLogic6 _ _ _ Shared03.fact621 Shared03.fact375 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact462 : TopologyByExample.BSpace (sp31) :=
  propLogic32 _ _ _ Shared03.fact1121 fact461 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact463 : TopologyByExample.BSpace (sp17) :=
  propLogic32 _ _ _ Shared03.fact1185 fact462 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact464 : TopologyByExample.CSpace (sp31) :=
  propLogic32 _ _ _ Shared03.fact1124 fact14 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact465 : TopologyByExample.CSpace (sp17) :=
  propLogic32 _ _ _ Shared03.fact1186 fact464 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact466 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic32 _ _ _ Shared03.fact130 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact467 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic32 _ _ _ Shared01.fact937 fact466 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact468 : ¬(CompactSpace (sp17)) :=
  propLogic27 _ _ _ Shared01.fact930 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact469 : LocallyCompactSpace (sp31) :=
  propLogic32 _ _ _ Shared03.fact129 fact22 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact470 : LocallyCompactSpace (sp17) :=
  propLogic32 _ _ _ Shared01.fact925 fact469 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact471 : PrespectralSpace (sp55) :=
  propLogic6 _ _ _ Shared03.fact632 fact212 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact472 : PrespectralSpace (sp31) :=
  propLogic32 _ _ _ Shared03.fact704 fact471 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact473 : PrespectralSpace (sp17) :=
  propLogic32 _ _ _ Shared01.fact933 fact472 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact474 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic32 _ _ _ Shared02.fact376 fact308 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact475 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic32 _ _ _ Shared02.fact1182 fact474 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact476 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic27 _ _ _ Shared01.fact944 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact477 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic27 _ _ _ Shared03.fact905 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact478 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic30 _ _ _ fact477 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact479 : ¬(Finite (sp17)) :=
  propLogic27 _ _ _ Shared01.fact929 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact480 : ¬(Countable (sp17)) :=
  propLogic27 _ _ _ Shared03.fact1196 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact481 : ¬(FirstCountableTopology (sp31)) :=
  propLogic30 _ _ _ fact32 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact482 : ¬(FirstCountableTopology (sp17)) :=
  propLogic30 _ _ _ fact481 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact483 : ¬(SecondCountableTopology (sp17)) :=
  propLogic27 _ _ _ Shared03.fact1197 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact484 : ¬(BaireSpace (sp31)) :=
  propLogic27 _ _ _ Shared03.fact695 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact485 : ¬(BaireSpace (sp17)) :=
  propLogic30 _ _ _ fact484 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact486 : T0Space (sp31) :=
  propLogic32 _ _ _ Shared03.fact179 fact39 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact487 : T0Space (sp17) :=
  propLogic32 _ _ _ Shared03.fact1206 fact486 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact488 : ¬(TopologyByExample.TDSpace (sp67)) :=
  propLogic34 _ _ _ Shared03.fact390 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact489 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic30 _ _ _ fact488 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact490 : ¬(T1Space (sp67)) :=
  propLogic29 _ _ _ Shared03.fact730 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact491 : ¬(T1Space (sp50)) :=
  propLogic30 _ _ _ fact490 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact492 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact885 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact493 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic30 _ _ _ fact492 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact494 : ¬(T2Space (sp67)) :=
  propLogic29 _ _ _ Shared03.fact901 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact495 : ¬(T2Space (sp50)) :=
  propLogic30 _ _ _ fact494 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact496 : ¬(TopologyByExample.DSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact141 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact497 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic30 _ _ _ fact496 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact498 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact894 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact499 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic30 _ _ _ fact498 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact500 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact895 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact501 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic30 _ _ _ fact500 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact502 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic34 _ _ _ Shared03.fact374 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact503 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic30 _ _ _ fact502 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact504 : TopologyByExample.ScottTopologySpace (sp67) :=
  propLogic53 _ _ _ Shared03.fact989 Shared03.fact388 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact505 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic32 _ _ _ Shared02.fact1204 fact504 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact506 : TopologyByExample.BSpace (sp67) :=
  propLogic53 _ _ _ Shared03.fact1121 Shared03.fact375 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact507 : TopologyByExample.BSpace (sp50) :=
  propLogic32 _ _ _ Shared03.fact1185 fact506 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact508 : TopologyByExample.CSpace (sp67) :=
  propLogic53 _ _ _ Shared03.fact1124 Shared03.fact376 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact509 : TopologyByExample.CSpace (sp50) :=
  propLogic32 _ _ _ Shared03.fact1186 fact508 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact510 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic53 _ _ _ Shared03.fact130 fact17 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact511 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic32 _ _ _ Shared01.fact937 fact510 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact512 : ¬(CompactSpace (sp50)) :=
  propLogic27 _ _ _ Shared01.fact930 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact513 : LocallyCompactSpace (sp67) :=
  propLogic53 _ _ _ Shared03.fact129 Shared03.fact377 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact514 : LocallyCompactSpace (sp50) :=
  propLogic32 _ _ _ Shared01.fact925 fact513 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact515 : PrespectralSpace (sp67) :=
  propLogic53 _ _ _ Shared03.fact704 fact212 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact516 : PrespectralSpace (sp50) :=
  propLogic32 _ _ _ Shared01.fact933 fact515 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact517 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic53 _ _ _ Shared02.fact376 Shared03.fact383 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact518 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic32 _ _ _ Shared02.fact1182 fact517 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact519 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic27 _ _ _ Shared01.fact944 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact520 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact905 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact521 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic30 _ _ _ fact520 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact522 : ¬(Finite (sp50)) :=
  propLogic27 _ _ _ Shared01.fact929 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact523 : ¬(Countable (sp50)) :=
  propLogic27 _ _ _ Shared03.fact1196 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact524 : ¬(FirstCountableTopology (sp67)) :=
  propLogic34 _ _ _ Shared03.fact373 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact525 : ¬(FirstCountableTopology (sp50)) :=
  propLogic30 _ _ _ fact524 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact526 : ¬(SecondCountableTopology (sp50)) :=
  propLogic27 _ _ _ Shared03.fact1197 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact527 : ¬(BaireSpace (sp67)) :=
  propLogic29 _ _ _ Shared03.fact695 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact528 : ¬(BaireSpace (sp50)) :=
  propLogic30 _ _ _ fact527 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact529 : T0Space (sp67) :=
  propLogic53 _ _ _ Shared03.fact179 Shared03.fact391 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact530 : T0Space (sp50) :=
  propLogic32 _ _ _ Shared03.fact1206 fact529 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact531 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic30 _ _ _ fact443 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact532 : ¬(T1Space (sp4)) :=
  propLogic27 _ _ _ Shared01.fact308 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact533 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic27 _ _ _ Shared01.fact288 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact534 : ¬(T2Space (sp4)) :=
  propLogic27 _ _ _ Shared01.fact310 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact535 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic30 _ _ _ fact451 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact536 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic30 _ _ _ fact453 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact537 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic30 _ _ _ fact455 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact538 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic30 _ _ _ fact457 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact539 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic30 _ _ _ fact459 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact540 : TopologyByExample.BSpace (sp4) :=
  propLogic32 _ _ _ Shared01.fact250 fact462 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact541 : TopologyByExample.CSpace (sp4) :=
  propLogic32 _ _ _ Shared01.fact260 fact464 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact542 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic32 _ _ _ Shared01.fact273 fact466 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact543 : CompactSpace (sp55) :=
  propLogic6 _ _ _ Shared03.fact630 Shared03.fact384 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact544 : CompactSpace (sp31) :=
  propLogic32 _ _ _ Shared03.fact116 fact543 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact545 : CompactSpace (sp4) :=
  propLogic32 _ _ _ Shared01.fact264 fact544 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact546 : LocallyCompactSpace (sp4) :=
  propLogic32 _ _ _ Shared01.fact289 fact469 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact547 : PrespectralSpace (sp4) :=
  propLogic32 _ _ _ Shared01.fact268 fact472 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact548 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic32 _ _ _ Shared01.fact261 fact474 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact549 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic27 _ _ _ Shared01.fact277 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact550 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic27 _ _ _ Shared01.fact321 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact551 : ¬(Finite (sp4)) :=
  propLogic27 _ _ _ Shared01.fact278 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact552 : ¬(Countable (sp4)) :=
  propLogic27 _ _ _ Shared01.fact275 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact553 : ¬(FirstCountableTopology (sp4)) :=
  propLogic30 _ _ _ fact481 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact554 : ¬(SecondCountableTopology (sp4)) :=
  propLogic27 _ _ _ Shared01.fact295 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact555 : ¬(BaireSpace (sp4)) :=
  propLogic30 _ _ _ fact484 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact556 : T0Space (sp4) :=
  propLogic32 _ _ _ Shared01.fact307 fact486 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact557 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic30 _ _ _ fact488 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact558 : ¬(T1Space (sp26)) :=
  propLogic27 _ _ _ Shared01.fact308 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact559 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic27 _ _ _ Shared01.fact288 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact560 : ¬(T2Space (sp26)) :=
  propLogic27 _ _ _ Shared01.fact310 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact561 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic30 _ _ _ fact496 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact562 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic30 _ _ _ fact498 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact563 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic30 _ _ _ fact500 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact564 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic30 _ _ _ fact502 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact565 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic32 _ _ _ Shared01.fact293 fact504 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact566 : TopologyByExample.BSpace (sp26) :=
  propLogic32 _ _ _ Shared01.fact250 fact506 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact567 : TopologyByExample.CSpace (sp26) :=
  propLogic32 _ _ _ Shared01.fact260 fact508 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact568 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic32 _ _ _ Shared01.fact273 fact510 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact569 : CompactSpace (sp67) :=
  propLogic53 _ _ _ Shared03.fact116 Shared03.fact384 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact570 : CompactSpace (sp26) :=
  propLogic32 _ _ _ Shared01.fact264 fact569 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact571 : LocallyCompactSpace (sp26) :=
  propLogic32 _ _ _ Shared01.fact289 fact513 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact572 : PrespectralSpace (sp26) :=
  propLogic32 _ _ _ Shared01.fact268 fact515 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact573 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic32 _ _ _ Shared01.fact261 fact517 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact574 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic27 _ _ _ Shared01.fact277 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact575 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic27 _ _ _ Shared01.fact321 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact576 : ¬(Finite (sp26)) :=
  propLogic27 _ _ _ Shared01.fact278 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact577 : ¬(Countable (sp26)) :=
  propLogic27 _ _ _ Shared01.fact275 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact578 : ¬(FirstCountableTopology (sp26)) :=
  propLogic30 _ _ _ fact524 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact579 : ¬(SecondCountableTopology (sp26)) :=
  propLogic27 _ _ _ Shared01.fact295 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact580 : ¬(BaireSpace (sp26)) :=
  propLogic30 _ _ _ fact527 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact581 : T0Space (sp26) :=
  propLogic32 _ _ _ Shared01.fact307 fact529 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact582 : TopologicalSpace.NoetherianSpace (sp31) :=
  propLogic32 _ _ _ Shared03.fact115 fact307 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact583 : ¬(Finite (sp31)) :=
  propLogic27 _ _ _ Shared03.fact880 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact584 : ¬(Countable (sp31)) :=
  propLogic30 _ _ _ fact315 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact585 : ¬(SecondCountableTopology (sp31)) :=
  propLogic30 _ _ _ fact35 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact586 : TopologicalSpace.NoetherianSpace (sp67) :=
  propLogic53 _ _ _ Shared03.fact115 Shared03.fact382 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact587 : ¬(Finite (sp67)) :=
  propLogic29 _ _ _ Shared03.fact880 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact588 : ¬(Countable (sp67)) :=
  propLogic34 _ _ _ Shared03.fact385 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact589 : ¬(SecondCountableTopology (sp67)) :=
  propLogic34 _ _ _ Shared03.fact389 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact590 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic27 _ _ _ Shared03.fact171 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact591 : ¬(T1Space (sp48)) :=
  propLogic27 _ _ _ Shared03.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact592 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic27 _ _ _ Shared03.fact367 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact593 : ¬(T2Space (sp48)) :=
  propLogic27 _ _ _ Shared03.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition594 : Nonempty (CofiniteTopology ℕ) := by
  have h1254 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1254
  have h1253 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1254
    exact (inferInstance))
  exact h1253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition595 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := by
  have h1256 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := inferInstance
  exact h1256
private theorem fact596 : ¬(TopologyByExample.DSpace (sp70)) :=
  have _h1255 : Nonempty (CofiniteTopology ℕ) := condition594
  have _h1257 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition595
  propLogic34 _ _ _ Shared03.fact1307 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact597 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic30 _ _ _ fact596 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact598 : ¬(TopologyByExample.WellFilteredSpace (sp70)) :=
  have _h1262 : Nonempty (CofiniteTopology ℕ) := condition594
  have _h1263 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition595
  propLogic35 _ _ _ _ _ Shared03.fact557 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact599 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic30 _ _ _ fact598 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact600 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  have _h1268 : Nonempty (CofiniteTopology ℕ) := condition594
  have _h1269 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition595
  propLogic29 _ _ _ Shared03.fact558 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact601 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic30 _ _ _ fact600 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact602 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic27 _ _ _ Shared03.fact357 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact603 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  have _h1276 : Nonempty (CofiniteTopology ℕ) := condition594
  have _h1277 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition595
  propLogic35 _ _ _ _ _ Shared03.fact1078 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact604 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic30 _ _ _ fact603 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact605 : ¬(TopologyByExample.BSpace (sp70)) :=
  have _h1282 : Nonempty (CofiniteTopology ℕ) := condition594
  have _h1283 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition595
  propLogic29 _ _ _ Shared03.fact1050 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact606 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic30 _ _ _ fact605 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact607 : ¬(TopologyByExample.CSpace (sp70)) :=
  have _h1288 : Nonempty (CofiniteTopology ℕ) := condition594
  have _h1289 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition595
  propLogic29 _ _ _ Shared03.fact1049 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact608 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic30 _ _ _ fact607 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact609 : TopologyByExample.CoreCompactSpace (sp70) :=
  propLogic6 _ _ _ Shared03.fact677 Shared02.fact462 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact610 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic32 _ _ _ Shared03.fact126 fact609 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact611 : CompactSpace (sp70) :=
  propLogic6 _ _ _ Shared03.fact671 Shared03.fact1304 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact612 : CompactSpace (sp48) :=
  propLogic32 _ _ _ Shared03.fact113 fact611 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact613 : LocallyCompactSpace (sp70) :=
  propLogic6 _ _ _ Shared03.fact676 Shared02.fact461 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact614 : LocallyCompactSpace (sp48) :=
  propLogic32 _ _ _ Shared03.fact125 fact613 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact615 : PrespectralSpace (sp70) :=
  propLogic6 _ _ _ Shared03.fact674 Shared02.fact460 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact616 : PrespectralSpace (sp48) :=
  propLogic32 _ _ _ Shared03.fact363 fact615 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact617 : TopologicalSpace.NoetherianSpace (sp70) :=
  propLogic6 _ _ _ Shared03.fact673 Shared03.fact1300 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact618 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic1 _ _ fact617 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp70)))
private theorem fact619 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic32 _ _ _ Shared03.fact362 fact618 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact620 : TopologicalSpace.NoetherianSpace (sp48) :=
  propLogic32 _ _ _ Shared03.fact112 fact617 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact621 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic27 _ _ _ Shared03.fact372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact622 : ¬(Finite (sp48)) :=
  propLogic27 _ _ _ Shared03.fact364 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact623 : ¬(Countable (sp70)) :=
  have _h1322 : Nonempty (CofiniteTopology ℕ) := condition594
  have _h1323 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition595
  propLogic34 _ _ _ Shared03.fact1319 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact624 : ¬(Countable (sp48)) :=
  propLogic30 _ _ _ fact623 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact625 : FirstCountableTopology (sp70) :=
  propLogic6 _ _ _ Shared03.fact546 Shared03.fact1311 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact626 : FirstCountableTopology (sp48) :=
  propLogic32 _ _ _ Shared03.fact366 fact625 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact627 : ¬(SecondCountableTopology (sp70)) :=
  have _h1332 : Nonempty (CofiniteTopology ℕ) := condition594
  propLogic16 _ _ Shared03.fact1320 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact628 : ¬(SecondCountableTopology (sp48)) :=
  propLogic30 _ _ _ fact627 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact629 : ¬(BaireSpace (sp70)) :=
  have _h1337 : Nonempty (CofiniteTopology ℕ) := condition594
  have _h1338 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition595
  propLogic57 _ _ _ _ _ _ _ Shared03.fact531 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact630 : ¬(BaireSpace (sp48)) :=
  propLogic30 _ _ _ fact629 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact631 : T0Space (sp70) :=
  propLogic6 _ _ _ Shared03.fact564 Shared03.fact1318 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact632 : T0Space (sp48) :=
  propLogic32 _ _ _ Shared03.fact177 fact631 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact633 : TopologyByExample.TDSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic46 _ _ _ Shared03.fact1318 Shared03.fact1310 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact634 : TopologyByExample.TDSpace (sp70) :=
  propLogic6 _ _ _ Shared03.fact561 fact633 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact635 : ¬(T1Space (sp70)) :=
  have _h1350 : Nonempty (CofiniteTopology ℕ) := condition594
  have _h1351 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition595
  propLogic34 _ _ _ Shared02.fact473 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact636 : ¬(TopologyByExample.KCSpace (sp70)) :=
  have _h1354 : Nonempty (CofiniteTopology ℕ) := condition594
  have _h1355 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition595
  propLogic58 _ _ _ Shared02.fact312 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact637 : ¬(T2Space (sp70)) :=
  have _h1358 : Nonempty (CofiniteTopology ℕ) := condition594
  have _h1359 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition595
  propLogic29 _ _ _ Shared02.fact316 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact638 : ¬(AlexandrovDiscrete (sp70)) :=
  have _h1362 : Nonempty (CofiniteTopology ℕ) := condition594
  have _h1363 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition595
  propLogic29 _ _ _ Shared03.fact1077 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact639 : ¬(ZeroDimensionalSpace (sp70)) :=
  have _h1366 : Nonempty (CofiniteTopology ℕ) := condition594
  have _h1367 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition595
  propLogic29 _ _ _ Shared02.fact318 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact640 : ¬(Finite (sp70)) :=
  have _h1370 : Nonempty (CofiniteTopology ℕ) := condition594
  have _h1371 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition595
  propLogic29 _ _ _ Shared02.fact309 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact641 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic37 _ _ _ Shared01.fact1370 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact642 : ¬(T1Space (sp34)) :=
  propLogic39 _ _ _ Shared03.fact730 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact643 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic39 _ _ _ Shared03.fact885 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact644 : ¬(T2Space (sp34)) :=
  propLogic39 _ _ _ Shared03.fact901 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact645 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic39 _ _ _ Shared03.fact141 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact646 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic39 _ _ _ Shared03.fact894 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact647 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic39 _ _ _ Shared03.fact895 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact648 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic37 _ _ _ Shared01.fact1334 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact649 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic54 _ _ _ Shared03.fact989 Shared03.fact1316 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact650 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic37 _ _ _ Shared01.fact1335 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact651 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic37 _ _ _ Shared01.fact1338 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact652 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic54 _ _ _ Shared03.fact130 Shared01.fact1350 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact653 : CompactSpace (sp34) :=
  propLogic54 _ _ _ Shared03.fact116 Shared03.fact1305 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact654 : LocallyCompactSpace (sp34) :=
  propLogic54 _ _ _ Shared03.fact129 Shared01.fact1361 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact655 : PrespectralSpace (sp34) :=
  propLogic54 _ _ _ Shared03.fact704 Shared01.fact1346 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact656 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic54 _ _ _ Shared02.fact376 Shared03.fact1302 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact657 : TopologicalSpace.NoetherianSpace (sp56) :=
  propLogic54 _ _ _ Shared03.fact1280 Shared03.fact1300 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact658 : TopologicalSpace.NoetherianSpace (sp34) :=
  propLogic54 _ _ _ Shared03.fact115 fact657 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact659 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic39 _ _ _ Shared03.fact905 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact660 : ¬(Finite (sp34)) :=
  propLogic39 _ _ _ Shared03.fact880 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact661 : ¬(Countable (sp34)) :=
  propLogic37 _ _ _ Shared01.fact1352 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact662 : FirstCountableTopology (sp34) :=
  propLogic54 _ _ _ Shared03.fact883 Shared03.fact1312 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact663 : ¬(SecondCountableTopology (sp34)) :=
  propLogic37 _ _ _ Shared03.fact1321 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact664 : ¬(BaireSpace (sp34)) :=
  propLogic39 _ _ _ Shared03.fact695 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact665 : T0Space (sp34) :=
  propLogic54 _ _ _ Shared03.fact179 Shared03.fact1327 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp56)))
private theorem fact666 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic39 _ _ _ Shared03.fact171 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact667 : ¬(T1Space (sp38)) :=
  propLogic39 _ _ _ Shared03.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact668 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic39 _ _ _ Shared03.fact367 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact669 : ¬(T2Space (sp38)) :=
  propLogic39 _ _ _ Shared03.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact670 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic29 _ _ _ Shared03.fact141 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact671 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic37 _ _ _ fact670 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact672 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic29 _ _ _ Shared03.fact894 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact673 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic37 _ _ _ fact672 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact674 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic29 _ _ _ Shared03.fact895 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact675 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic37 _ _ _ fact674 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact676 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic39 _ _ _ Shared03.fact357 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact677 : TopologyByExample.ScottTopologySpace (sp63) :=
  propLogic53 _ _ _ Shared03.fact989 Shared03.fact1315 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact678 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic54 _ _ _ Shared03.fact368 fact677 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact679 : TopologyByExample.BSpace (sp63) :=
  propLogic53 _ _ _ Shared03.fact1121 Shared02.fact454 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact680 : TopologyByExample.BSpace (sp38) :=
  propLogic54 _ _ _ Shared03.fact123 fact679 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact681 : TopologyByExample.CSpace (sp63) :=
  propLogic53 _ _ _ Shared03.fact1124 Shared02.fact456 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact682 : TopologyByExample.CSpace (sp38) :=
  propLogic54 _ _ _ Shared03.fact124 fact681 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact683 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic53 _ _ _ Shared03.fact130 Shared02.fact462 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact684 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic54 _ _ _ Shared03.fact126 fact683 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact685 : CompactSpace (sp63) :=
  propLogic53 _ _ _ Shared03.fact116 Shared03.fact1304 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact686 : CompactSpace (sp38) :=
  propLogic54 _ _ _ Shared03.fact113 fact685 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact687 : LocallyCompactSpace (sp63) :=
  propLogic53 _ _ _ Shared03.fact129 Shared02.fact461 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact688 : LocallyCompactSpace (sp38) :=
  propLogic54 _ _ _ Shared03.fact125 fact687 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact689 : PrespectralSpace (sp63) :=
  propLogic53 _ _ _ Shared03.fact704 Shared02.fact460 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact690 : PrespectralSpace (sp38) :=
  propLogic54 _ _ _ Shared03.fact363 fact689 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact691 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic53 _ _ _ Shared02.fact376 Shared03.fact1301 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact692 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic54 _ _ _ Shared03.fact362 fact691 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact693 : TopologicalSpace.NoetherianSpace (sp63) :=
  propLogic53 _ _ _ Shared03.fact115 Shared03.fact1300 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact694 : TopologicalSpace.NoetherianSpace (sp38) :=
  propLogic54 _ _ _ Shared03.fact112 fact693 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact695 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic39 _ _ _ Shared03.fact372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact696 : ¬(Finite (sp38)) :=
  propLogic39 _ _ _ Shared03.fact364 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact697 : ¬(Countable (sp63)) :=
  propLogic34 _ _ _ Shared03.fact1319 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact698 : ¬(Countable (sp38)) :=
  propLogic37 _ _ _ fact697 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact699 : FirstCountableTopology (sp63) :=
  propLogic53 _ _ _ Shared03.fact883 Shared03.fact1311 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact700 : FirstCountableTopology (sp38) :=
  propLogic54 _ _ _ Shared03.fact366 fact699 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact701 : ¬(SecondCountableTopology (sp63)) :=
  propLogic34 _ _ _ Shared03.fact1320 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact702 : ¬(SecondCountableTopology (sp38)) :=
  propLogic37 _ _ _ fact701 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact703 : ¬(BaireSpace (sp63)) :=
  propLogic29 _ _ _ Shared03.fact695 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact704 : ¬(BaireSpace (sp38)) :=
  propLogic37 _ _ _ fact703 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact705 : T0Space (sp63) :=
  propLogic53 _ _ _ Shared03.fact179 Shared03.fact1318 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact706 : T0Space (sp38) :=
  propLogic54 _ _ _ Shared03.fact177 fact705 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact707 : TopologyByExample.TDSpace (sp63) :=
  propLogic53 _ _ _ Shared03.fact726 fact633 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact708 : ¬(T1Space (sp63)) :=
  propLogic29 _ _ _ Shared03.fact730 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact709 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic29 _ _ _ Shared03.fact885 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact710 : ¬(T2Space (sp63)) :=
  propLogic29 _ _ _ Shared03.fact901 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact711 : AlexandrovDiscrete (sp63) :=
  propLogic53 _ _ _ Shared03.fact128 Shared03.fact1310 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact712 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic29 _ _ _ Shared03.fact905 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact713 : ¬(Finite (sp63)) :=
  propLogic29 _ _ _ Shared03.fact880 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact714 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic37 _ _ _ Shared02.fact127 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact715 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic30 _ _ _ fact714 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact716 : ¬(T1Space (sp18)) :=
  propLogic27 _ _ _ Shared03.fact598 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact717 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic27 _ _ _ Shared03.fact590 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact718 : ¬(T2Space (sp18)) :=
  propLogic27 _ _ _ Shared03.fact599 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact719 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic39 _ _ _ Shared03.fact1307 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact720 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic30 _ _ _ fact719 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact721 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic37 _ _ _ Shared02.fact132 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact722 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic30 _ _ _ fact721 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact723 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic37 _ _ _ Shared02.fact125 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact724 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic30 _ _ _ fact723 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact725 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic37 _ _ _ Shared02.fact94 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact726 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic30 _ _ _ fact725 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact727 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic54 _ _ _ Shared03.fact1315 Shared02.fact121 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact728 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic32 _ _ _ Shared03.fact594 fact727 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact729 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic37 _ _ _ Shared02.fact99 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact730 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic30 _ _ _ fact729 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact731 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic37 _ _ _ Shared02.fact101 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact732 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic30 _ _ _ fact731 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact733 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic37 _ _ _ Shared02.fact110 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact734 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic30 _ _ _ fact733 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact735 : ¬(CompactSpace (sp40)) :=
  propLogic37 _ _ _ Shared02.fact105 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact736 : ¬(CompactSpace (sp18)) :=
  propLogic30 _ _ _ fact735 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact737 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic37 _ _ _ Shared02.fact116 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact738 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic30 _ _ _ fact737 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact739 : ¬(PrespectralSpace (sp40)) :=
  propLogic37 _ _ _ Shared02.fact109 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact740 : ¬(PrespectralSpace (sp18)) :=
  propLogic30 _ _ _ fact739 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact741 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic27 _ _ _ Shared03.fact105 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact742 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic27 _ _ _ Shared03.fact158 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact743 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic27 _ _ _ Shared03.fact601 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact744 : ¬(Finite (sp18)) :=
  propLogic27 _ _ _ Shared03.fact587 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact745 : ¬(Countable (sp40)) :=
  propLogic39 _ _ _ Shared03.fact1319 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact746 : ¬(Countable (sp18)) :=
  propLogic30 _ _ _ fact745 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact747 : ¬(FirstCountableTopology (sp40)) :=
  propLogic37 _ _ _ Shared02.fact113 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact748 : ¬(FirstCountableTopology (sp18)) :=
  propLogic30 _ _ _ fact747 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact749 : ¬(SecondCountableTopology (sp40)) :=
  propLogic37 _ _ _ Shared02.fact122 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact750 : ¬(SecondCountableTopology (sp18)) :=
  propLogic30 _ _ _ fact749 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact751 : BaireSpace (sp40) :=
  propLogic54 _ _ _ Shared03.fact1295 Shared02.fact100 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact752 : BaireSpace (sp18) :=
  propLogic32 _ _ _ Shared03.fact582 fact751 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact753 : T0Space (sp40) :=
  propLogic54 _ _ _ Shared03.fact1318 Shared02.fact129 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact754 : T0Space (sp18) :=
  propLogic32 _ _ _ Shared03.fact176 fact753 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp40)))
private theorem fact755 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic31 _ _ fact715 («conditional_rule.open-extension-t-d» (X := (sp18)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition756 : Nonempty (sp18) := by
  have h1605 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  let : Nonempty TopologyByExample.PosetTwoZeros := h1605
  have h1604 : Nonempty (sp18) := inferInstance
  exact h1604
private theorem fact757 : ¬(T1Space (sp7)) :=
  have _h1606 : Nonempty (sp18) := condition756
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp18)))
private theorem fact758 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h1609 : Nonempty (sp18) := condition756
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp18)))
private theorem fact759 : ¬(T2Space (sp7)) :=
  have _h1612 : Nonempty (sp18) := condition756
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp18)))
private theorem fact760 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic31 _ _ fact720 («conditional_rule.open-extension-d-space» (X := (sp18)))
private theorem fact761 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic31 _ _ fact722 («conditional_rule.open-extension-well-filtered» (X := (sp18)))
private theorem fact762 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic31 _ _ fact724 («conditional_rule.open-extension-sober» (X := (sp18)))
private theorem fact763 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic31 _ _ fact726 («conditional_rule.open-extension-alexandrov» (X := (sp18)))
private theorem fact764 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic33 _ _ fact728 («conditional_rule.open-extension-scott» (X := (sp18)))
private theorem fact765 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic31 _ _ fact730 («conditional_rule.open-extension-b-space» (X := (sp18)))
private theorem fact766 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic31 _ _ fact732 («conditional_rule.open-extension-c-space» (X := (sp18)))
private theorem fact767 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic31 _ _ fact734 («conditional_rule.open-extension-core-compact» (X := (sp18)))
private theorem fact768 : CompactSpace (sp7) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp18)))
private theorem fact769 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic31 _ _ fact738 («conditional_rule.open-extension-locally-compact» (X := (sp18)))
private theorem fact770 : ¬(PrespectralSpace (sp7)) :=
  propLogic31 _ _ fact740 («conditional_rule.open-extension-compact-open-basis» (X := (sp18)))
private theorem fact771 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic31 _ _ fact741 («conditional_rule.open-extension-coherent» (X := (sp18)))
private theorem fact772 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic31 _ _ fact742 («conditional_rule.open-extension-noetherian» (X := (sp18)))
private theorem fact773 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h1641 : Nonempty (sp18) := condition756
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact774 : ¬(Finite (sp7)) :=
  propLogic31 _ _ fact744 («conditional_rule.open-extension-finite» (X := (sp18)))
private theorem fact775 : ¬(Countable (sp7)) :=
  propLogic31 _ _ fact746 («conditional_rule.open-extension-countable» (X := (sp18)))
private theorem fact776 : ¬(FirstCountableTopology (sp7)) :=
  propLogic31 _ _ fact748 («conditional_rule.open-extension-first-countable» (X := (sp18)))
private theorem fact777 : ¬(SecondCountableTopology (sp7)) :=
  propLogic31 _ _ fact750 («conditional_rule.open-extension-second-countable» (X := (sp18)))
private theorem fact778 : BaireSpace (sp7) :=
  propLogic33 _ _ fact752 («conditional_rule.open-extension-baire» (X := (sp18)))
private theorem fact779 : T0Space (sp7) :=
  propLogic33 _ _ fact754 («conditional_rule.open-extension-t0» (X := (sp18)))
private theorem fact780 : T1Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic20 _ _ Shared02.fact421 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OmegaOne)))
private theorem fact781 : TopologyByExample.TDSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact780 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact782 : TopologyByExample.TDSpace (sp65) :=
  propLogic40 _ _ _ Shared03.fact260 fact781 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact783 : T1Space (sp65) :=
  propLogic40 _ _ _ Shared03.fact259 fact780 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition784 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h1665 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1665
  have h1666 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1665
    exact (inferInstance))
  let : Nonempty Bool := h1666
  have h1664 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h1665
    let h_nonempty := h1666
    exact (inferInstance))
  exact h1664
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition785 : Nonempty (OnePoint TopologyByExample.OmegaOne) := by
  have h1668 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  exact h1668
private theorem fact786 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h1667 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition784
  have _h1669 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic109 _ _ _ Shared03.fact275 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact787 : ¬(T2Space (sp65)) :=
  have _h1672 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition784
  have _h1673 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic39 _ _ _ Shared03.fact279 («conditional_rule.product-t2» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact788 : TopologyByExample.DSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact780 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact789 : TopologyByExample.DSpace (sp65) :=
  propLogic40 _ _ _ Shared03.fact272 fact788 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact790 : TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic83 _ _ _ _ _ _ _ _ _ _ Shared02.fact420 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OmegaOne)))
private theorem fact791 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic40 _ _ _ Shared03.fact280 fact790 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact792 : TopologyByExample.SoberSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic106 _ _ _ _ _ _ _ _ _ _ Shared02.fact420 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OmegaOne)))
private theorem fact793 : TopologyByExample.SoberSpace (sp65) :=
  propLogic40 _ _ _ Shared03.fact277 fact792 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact794 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h1688 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition784
  have _h1689 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic39 _ _ _ Shared03.fact256 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact795 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h1692 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition784
  have _h1693 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic70 _ _ _ _ _ Shared03.fact276 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact796 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h1696 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition784
  have _h1697 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic39 _ _ _ Shared03.fact255 («conditional_rule.product-b-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact797 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h1700 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition784
  have _h1701 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic39 _ _ _ Shared03.fact261 («conditional_rule.product-c-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact798 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic78 _ _ _ _ Shared02.fact431 Shared02.fact440 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact799 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic40 _ _ _ Shared03.fact269 fact798 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact800 : ¬(CompactSpace (sp65)) :=
  have _h1708 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition784
  have _h1709 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic39 _ _ _ Shared03.fact265 («conditional_rule.product-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact801 : LocallyCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic46 _ _ _ fact792 fact798 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact802 : LocallyCompactSpace (sp65) :=
  propLogic40 _ _ _ Shared03.fact268 fact801 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact803 : ¬(PrespectralSpace (sp65)) :=
  have _h1716 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition784
  have _h1717 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic39 _ _ _ Shared03.fact254 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact804 : ¬(TopologyByExample.CoherentSpace (sp65)) :=
  have _h1720 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition784
  have _h1721 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic38 _ _ _ _ _ Shared03.fact262 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact805 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h1724 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition784
  have _h1725 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic39 _ _ _ Shared03.fact273 («conditional_rule.product-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact806 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h1728 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition784
  have _h1729 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic39 _ _ _ Shared03.fact281 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact807 : ¬(Finite (sp65)) :=
  have _h1732 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition784
  have _h1733 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic39 _ _ _ Shared03.fact274 («conditional_rule.product-finite» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact808 : ¬(Countable (sp65)) :=
  have _h1736 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition784
  have _h1737 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic39 _ _ _ Shared03.fact271 («conditional_rule.product-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact809 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
private theorem fact810 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact809 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
private theorem fact811 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic23 _ _ _ fact810 Shared02.fact433 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact812 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic123 _ _ _ Shared02.fact421 fact811 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact813 : ¬(FirstCountableTopology (sp65)) :=
  have _h1746 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition784
  propLogic16 _ _ fact812 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact814 : ¬(SecondCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic16 _ _ Shared02.fact449 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact815 : ¬(SecondCountableTopology (sp65)) :=
  have _h1751 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition784
  propLogic16 _ _ fact814 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact816 : BaireSpace (sp65) :=
  have _h1754 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition784
  have _h1755 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic67 _ _ _ _ _ _ _ Shared03.fact258 fact801 fact790 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact817 : T0Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic20 _ _ Shared02.fact451 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OmegaOne)))
private theorem fact818 : T0Space (sp65) :=
  propLogic40 _ _ _ Shared03.fact278 fact817 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact819 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic31 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp9)))
private theorem fact820 : ¬(T1Space (sp2)) :=
  have _h1764 : Nonempty (sp9) := condition87
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp9)))
private theorem fact821 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h1767 : Nonempty (sp9) := condition87
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp9)))
private theorem fact822 : ¬(T2Space (sp2)) :=
  have _h1770 : Nonempty (sp9) := condition87
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp9)))
private theorem fact823 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic31 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact824 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic31 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact825 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic31 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact826 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic28 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact827 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic36 _ _ _ fact12 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact828 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic31 _ _ fact13 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact829 : TopologyByExample.CSpace (sp2) :=
  propLogic33 _ _ fact16 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact830 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic33 _ _ fact20 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact831 : ¬(CompactSpace (sp2)) :=
  propLogic31 _ _ fact21 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact832 : LocallyCompactSpace (sp2) :=
  propLogic33 _ _ fact24 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact833 : ¬(PrespectralSpace (sp2)) :=
  propLogic31 _ _ fact25 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact834 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic31 _ _ fact27 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact835 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic31 _ _ fact28 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact836 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h1799 : Nonempty (sp9) := condition87
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp9)))
private theorem fact837 : ¬(Finite (sp2)) :=
  propLogic31 _ _ fact30 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact838 : ¬(Countable (sp2)) :=
  propLogic31 _ _ fact31 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact839 : ¬(FirstCountableTopology (sp2)) :=
  propLogic31 _ _ fact34 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact840 : ¬(SecondCountableTopology (sp2)) :=
  propLogic31 _ _ fact37 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact841 : BaireSpace (sp2) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact842 : T0Space (sp2) :=
  propLogic33 _ _ fact41 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact843 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic39 _ _ _ Shared01.fact1143 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact844 : ¬(T1Space (sp6)) :=
  propLogic39 _ _ _ Shared01.fact1145 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact845 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic39 _ _ _ Shared01.fact1137 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact846 : ¬(T2Space (sp6)) :=
  propLogic39 _ _ _ Shared01.fact1147 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact847 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic39 _ _ _ Shared03.fact1095 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact848 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic37 _ _ _ fact847 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact849 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic39 _ _ _ Shared03.fact1107 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact850 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic37 _ _ _ fact849 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact851 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic39 _ _ _ Shared03.fact1108 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact852 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic37 _ _ _ fact851 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact853 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic39 _ _ _ Shared01.fact1110 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact854 : TopologyByExample.ScottTopologySpace (sp41) :=
  propLogic54 _ _ _ Shared03.fact1235 fact58 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact855 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic54 _ _ _ Shared02.fact1205 fact854 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact856 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic39 _ _ _ Shared01.fact1113 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact857 : TopologyByExample.CSpace (sp41) :=
  propLogic54 _ _ _ Shared00.fact508 fact56 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact858 : TopologyByExample.CSpace (sp6) :=
  propLogic54 _ _ _ Shared01.fact1121 fact857 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact859 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic54 _ _ _ Shared01.fact1226 fact62 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact860 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic54 _ _ _ Shared01.fact1128 fact859 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact861 : ¬(CompactSpace (sp6)) :=
  propLogic39 _ _ _ Shared01.fact1125 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact862 : LocallyCompactSpace (sp41) :=
  propLogic54 _ _ _ Shared01.fact1225 fact65 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact863 : LocallyCompactSpace (sp6) :=
  propLogic54 _ _ _ Shared01.fact1138 fact862 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact864 : ¬(PrespectralSpace (sp6)) :=
  propLogic39 _ _ _ Shared01.fact1126 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact865 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic37 _ _ _ fact68 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact866 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic37 _ _ _ fact865 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact867 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic39 _ _ _ Shared01.fact1139 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact868 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic39 _ _ _ Shared01.fact1149 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact869 : ¬(Finite (sp6)) :=
  propLogic39 _ _ _ Shared01.fact1130 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact870 : ¬(Countable (sp6)) :=
  propLogic39 _ _ _ Shared01.fact1129 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact871 : ¬(FirstCountableTopology (sp41)) :=
  propLogic37 _ _ _ fact78 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact872 : ¬(FirstCountableTopology (sp6)) :=
  propLogic37 _ _ _ fact871 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact873 : ¬(SecondCountableTopology (sp6)) :=
  propLogic39 _ _ _ Shared02.fact1212 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact874 : BaireSpace (sp68) :=
  have _h1878 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h1879 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic67 _ _ _ _ _ _ _ Shared03.fact582 Shared03.fact377 Shared03.fact380 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact875 : BaireSpace (sp41) :=
  propLogic54 _ _ _ Shared03.fact1090 fact874 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact876 : BaireSpace (sp6) :=
  propLogic54 _ _ _ Shared02.fact1174 fact875 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact877 : T0Space (sp41) :=
  propLogic54 _ _ _ Shared03.fact1106 fact83 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact878 : T0Space (sp6) :=
  propLogic54 _ _ _ Shared02.fact1220 fact877 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp41)))
private theorem fact879 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic30 _ _ _ fact43 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact880 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic30 _ _ _ fact879 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact881 : ¬(T1Space (sp36)) :=
  propLogic30 _ _ _ fact45 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact882 : ¬(T1Space (sp22)) :=
  propLogic30 _ _ _ fact881 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact883 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic30 _ _ _ fact47 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact884 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic30 _ _ _ fact883 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact885 : ¬(T2Space (sp36)) :=
  propLogic30 _ _ _ fact49 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact886 : ¬(T2Space (sp22)) :=
  propLogic30 _ _ _ fact885 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact887 : TopologyByExample.DSpace (sp36) :=
  propLogic32 _ _ _ Shared03.fact1216 fact57 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact888 : TopologyByExample.DSpace (sp22) :=
  propLogic32 _ _ _ Shared03.fact1190 fact887 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact889 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic40 _ _ _ Shared03.fact600 Shared03.fact380 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact890 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic32 _ _ _ Shared03.fact1218 fact889 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact891 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic32 _ _ _ Shared01.fact927 fact890 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact892 : TopologyByExample.SoberSpace (sp68) :=
  propLogic40 _ _ _ Shared03.fact596 Shared03.fact379 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact893 : TopologyByExample.SoberSpace (sp36) :=
  propLogic32 _ _ _ Shared03.fact1217 fact892 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact894 : TopologyByExample.SoberSpace (sp22) :=
  propLogic32 _ _ _ Shared01.fact947 fact893 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact895 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic30 _ _ _ fact54 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact896 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic30 _ _ _ fact895 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact897 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic32 _ _ _ Shared03.fact1314 fact58 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact898 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic32 _ _ _ Shared02.fact1204 fact897 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact899 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic27 _ _ _ Shared03.fact1367 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact900 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic30 _ _ _ fact899 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact901 : TopologyByExample.CSpace (sp36) :=
  propLogic32 _ _ _ Shared03.fact1214 fact56 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact902 : TopologyByExample.CSpace (sp22) :=
  propLogic32 _ _ _ Shared03.fact1186 fact901 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact903 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic32 _ _ _ Shared03.fact1368 fact62 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact904 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic32 _ _ _ Shared01.fact937 fact903 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact905 : ¬(CompactSpace (sp22)) :=
  propLogic27 _ _ _ Shared01.fact930 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact906 : LocallyCompactSpace (sp36) :=
  propLogic32 _ _ _ Shared03.fact1215 fact65 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact907 : LocallyCompactSpace (sp22) :=
  propLogic32 _ _ _ Shared01.fact925 fact906 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact908 : ¬(PrespectralSpace (sp36)) :=
  propLogic27 _ _ _ Shared03.fact1366 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact909 : ¬(PrespectralSpace (sp22)) :=
  propLogic30 _ _ _ fact908 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact910 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic30 _ _ _ fact68 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact911 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic30 _ _ _ fact910 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact912 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic27 _ _ _ Shared01.fact944 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact913 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic30 _ _ _ fact72 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact914 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic30 _ _ _ fact913 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact915 : ¬(Finite (sp22)) :=
  propLogic27 _ _ _ Shared01.fact929 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact916 : ¬(Countable (sp22)) :=
  propLogic27 _ _ _ Shared03.fact1196 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact917 : ¬(FirstCountableTopology (sp36)) :=
  propLogic30 _ _ _ fact78 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact918 : ¬(FirstCountableTopology (sp22)) :=
  propLogic30 _ _ _ fact917 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact919 : ¬(SecondCountableTopology (sp22)) :=
  propLogic27 _ _ _ Shared03.fact1197 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact920 : BaireSpace (sp36) :=
  propLogic32 _ _ _ Shared03.fact1294 fact874 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact921 : BaireSpace (sp22) :=
  propLogic32 _ _ _ Shared02.fact1173 fact920 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact922 : T0Space (sp36) :=
  propLogic32 _ _ _ Shared03.fact1248 fact83 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact923 : T0Space (sp22) :=
  propLogic32 _ _ _ Shared03.fact1206 fact922 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp36)))
private theorem fact924 : TopologyByExample.TDSpace (sp71) :=
  propLogic40 _ _ _ Shared01.fact973 fact781 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact925 : T1Space (sp71) :=
  propLogic40 _ _ _ Shared01.fact972 fact780 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition926 : Nonempty TopologyByExample.Telophase := by
  have h1982 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h1982
private theorem fact927 : ¬(TopologyByExample.KCSpace (sp71)) :=
  have _h1983 : Nonempty TopologyByExample.Telophase := condition926
  have _h1984 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic109 _ _ _ Shared01.fact1446 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact928 : ¬(T2Space (sp71)) :=
  have _h1987 : Nonempty TopologyByExample.Telophase := condition926
  have _h1988 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic39 _ _ _ Shared01.fact1447 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact929 : TopologyByExample.DSpace (sp71) :=
  propLogic40 _ _ _ Shared01.fact990 fact788 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact930 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic40 _ _ _ Shared01.fact1012 fact790 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact931 : TopologyByExample.SoberSpace (sp71) :=
  propLogic40 _ _ _ Shared01.fact1004 fact792 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact932 : ¬(AlexandrovDiscrete (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact812 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact933 : ¬(AlexandrovDiscrete (sp71)) :=
  have _h1999 : Nonempty TopologyByExample.Telophase := condition926
  have _h2000 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic37 _ _ _ fact932 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact934 : ¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic7 _ _ _ fact781 fact932 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact935 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  have _h2005 : Nonempty TopologyByExample.Telophase := condition926
  have _h2006 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic42 _ _ _ _ _ fact934 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact936 : ¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic7 _ _ _ fact781 fact932 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact937 : ¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact936 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact938 : ¬(TopologyByExample.BSpace (sp71)) :=
  have _h2013 : Nonempty TopologyByExample.Telophase := condition926
  have _h2014 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic37 _ _ _ fact937 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact939 : ¬(TopologyByExample.CSpace (sp71)) :=
  have _h2017 : Nonempty TopologyByExample.Telophase := condition926
  have _h2018 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic37 _ _ _ fact936 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact940 : TopologyByExample.CoreCompactSpace (sp71) :=
  propLogic40 _ _ _ Shared01.fact983 fact798 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact941 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic12 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact942 : CompactSpace (sp71) :=
  propLogic40 _ _ _ Shared01.fact979 fact941 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact943 : LocallyCompactSpace (sp71) :=
  propLogic40 _ _ _ Shared01.fact982 fact801 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact944 : ¬(PrespectralSpace (sp71)) :=
  have _h2029 : Nonempty TopologyByExample.Telophase := condition926
  have _h2030 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic39 _ _ _ Shared01.fact965 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact945 : ¬(TopologyByExample.CoherentSpace (sp71)) :=
  have _h2033 : Nonempty TopologyByExample.Telophase := condition926
  have _h2034 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic38 _ _ _ _ _ Shared01.fact977 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact946 : ¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic16 _ _ Shared02.fact447 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OmegaOne)))
private theorem fact947 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  have _h2039 : Nonempty TopologyByExample.Telophase := condition926
  have _h2040 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic37 _ _ _ fact946 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact948 : ¬(ZeroDimensionalSpace (sp71)) :=
  have _h2043 : Nonempty TopologyByExample.Telophase := condition926
  have _h2044 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic39 _ _ _ Shared01.fact1448 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact949 : ¬(Finite (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ Shared02.fact445 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OmegaOne)))
private theorem fact950 : ¬(Finite (sp71)) :=
  have _h2049 : Nonempty TopologyByExample.Telophase := condition926
  have _h2050 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic37 _ _ _ fact949 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact951 : ¬(Countable (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ Shared02.fact443 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact952 : ¬(Countable (sp71)) :=
  have _h2055 : Nonempty TopologyByExample.Telophase := condition926
  have _h2056 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic37 _ _ _ fact951 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact953 : ¬(FirstCountableTopology (sp71)) :=
  have _h2059 : Nonempty TopologyByExample.Telophase := condition926
  propLogic16 _ _ fact812 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact954 : ¬(SecondCountableTopology (sp71)) :=
  have _h2062 : Nonempty TopologyByExample.Telophase := condition926
  propLogic16 _ _ fact814 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact955 : BaireSpace (sp71) :=
  have _h2065 : Nonempty TopologyByExample.Telophase := condition926
  have _h2066 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic67 _ _ _ _ _ _ _ Shared01.fact968 fact801 fact790 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact956 : T0Space (sp71) :=
  propLogic40 _ _ _ Shared01.fact1007 fact817 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact957 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic37 _ _ _ fact284 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact958 : ¬(T1Space (sp8)) :=
  propLogic37 _ _ _ fact286 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact959 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic37 _ _ _ fact288 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact960 : ¬(T2Space (sp8)) :=
  propLogic37 _ _ _ fact290 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact961 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic37 _ _ _ fact292 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact962 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic37 _ _ _ fact294 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact963 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic37 _ _ _ fact296 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact964 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic37 _ _ _ fact298 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact965 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic37 _ _ _ fact10 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact966 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic39 _ _ _ Shared00.fact1012 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact967 : TopologyByExample.CSpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact1236 fact14 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact968 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic54 _ _ _ Shared00.fact1029 fact18 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact969 : CompactSpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact1284 fact543 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact970 : LocallyCompactSpace (sp8) :=
  propLogic54 _ _ _ Shared00.fact1033 fact22 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact971 : ¬(PrespectralSpace (sp8)) :=
  propLogic39 _ _ _ Shared00.fact1025 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact972 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic39 _ _ _ Shared03.fact1223 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact973 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic39 _ _ _ Shared00.fact1035 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact974 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic37 _ _ _ fact311 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact975 : ¬(Finite (sp8)) :=
  propLogic37 _ _ _ fact313 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact976 : ¬(Countable (sp8)) :=
  propLogic37 _ _ _ fact315 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact977 : ¬(FirstCountableTopology (sp8)) :=
  propLogic37 _ _ _ fact32 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact978 : ¬(SecondCountableTopology (sp8)) :=
  propLogic37 _ _ _ fact35 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact979 : BaireSpace (sp55) :=
  have _h2116 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h2117 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic63 _ _ _ _ _ _ _ Shared03.fact623 Shared03.fact377 Shared03.fact380 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact980 : BaireSpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact1220 fact979 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact981 : T0Space (sp8) :=
  propLogic54 _ _ _ Shared03.fact1249 fact39 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp55)))
private theorem fact982 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic37 _ _ _ fact43 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact983 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic30 _ _ _ fact982 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact984 : ¬(T1Space (sp41)) :=
  propLogic39 _ _ _ Shared03.fact1112 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact985 : ¬(T1Space (sp12)) :=
  propLogic30 _ _ _ fact984 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact986 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic39 _ _ _ Shared03.fact1102 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact987 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic30 _ _ _ fact986 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact988 : ¬(T2Space (sp41)) :=
  propLogic39 _ _ _ Shared03.fact1114 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact989 : ¬(T2Space (sp12)) :=
  propLogic30 _ _ _ fact988 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact990 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic30 _ _ _ fact847 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact991 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic30 _ _ _ fact849 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact992 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic30 _ _ _ fact851 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact993 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic37 _ _ _ fact54 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact994 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic30 _ _ _ fact993 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact995 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic32 _ _ _ Shared03.fact1314 fact854 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact996 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic27 _ _ _ Shared03.fact1367 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact997 : TopologyByExample.CSpace (sp12) :=
  propLogic32 _ _ _ Shared03.fact1214 fact857 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact998 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic32 _ _ _ Shared03.fact1368 fact859 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact999 : CompactSpace (sp41) :=
  propLogic54 _ _ _ Shared03.fact1282 fact273 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact1000 : CompactSpace (sp12) :=
  propLogic32 _ _ _ Shared03.fact1283 fact999 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact1001 : LocallyCompactSpace (sp12) :=
  propLogic32 _ _ _ Shared03.fact1215 fact862 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact1002 : ¬(PrespectralSpace (sp12)) :=
  propLogic27 _ _ _ Shared03.fact1366 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact1003 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic30 _ _ _ fact865 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact1004 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic37 _ _ _ fact70 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact1005 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic30 _ _ _ fact1004 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact1006 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic39 _ _ _ Shared03.fact1118 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact1007 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic30 _ _ _ fact1006 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact1008 : ¬(Finite (sp41)) :=
  propLogic39 _ _ _ Shared03.fact1101 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact1009 : ¬(Finite (sp12)) :=
  propLogic30 _ _ _ fact1008 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact1010 : ¬(Countable (sp41)) :=
  propLogic37 _ _ _ fact76 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact1011 : ¬(Countable (sp12)) :=
  propLogic30 _ _ _ fact1010 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact1012 : ¬(FirstCountableTopology (sp12)) :=
  propLogic30 _ _ _ fact871 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact1013 : ¬(SecondCountableTopology (sp41)) :=
  propLogic37 _ _ _ fact80 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact1014 : ¬(SecondCountableTopology (sp12)) :=
  propLogic30 _ _ _ fact1013 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact1015 : BaireSpace (sp12) :=
  propLogic32 _ _ _ Shared03.fact1294 fact875 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact1016 : T0Space (sp12) :=
  propLogic32 _ _ _ Shared03.fact1248 fact877 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp41)))
private theorem fact1017 : CompactSpace (sp36) :=
  propLogic32 _ _ _ Shared03.fact1283 fact273 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact1018 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic30 _ _ _ fact70 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact1019 : ¬(Finite (sp36)) :=
  propLogic30 _ _ _ fact74 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact1020 : ¬(Countable (sp36)) :=
  propLogic30 _ _ _ fact76 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact1021 : ¬(SecondCountableTopology (sp36)) :=
  propLogic30 _ _ _ fact80 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact1022 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic37 _ _ _ Shared02.fact672 («conditional_rule.sum-t-d» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1023 : ¬(T1Space (sp14)) :=
  propLogic37 _ _ _ Shared02.fact675 («conditional_rule.sum-t1» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1024 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic37 _ _ _ Shared02.fact666 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1025 : ¬(T2Space (sp14)) :=
  propLogic37 _ _ _ Shared02.fact676 («conditional_rule.sum-t2» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1026 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic37 _ _ _ Shared02.fact663 («conditional_rule.sum-d-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1027 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic37 _ _ _ Shared02.fact677 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1028 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic37 _ _ _ Shared02.fact670 («conditional_rule.sum-sober» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1029 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic37 _ _ _ Shared02.fact644 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1030 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic37 _ _ _ Shared02.fact668 («conditional_rule.sum-scott» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1031 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic37 _ _ _ Shared02.fact647 («conditional_rule.sum-b-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1032 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic37 _ _ _ Shared02.fact654 («conditional_rule.sum-c-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1033 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic54 _ _ _ Shared00.fact995 Shared02.fact661 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1034 : ¬(CompactSpace (sp14)) :=
  propLogic39 _ _ _ Shared00.fact983 («conditional_rule.sum-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1035 : LocallyCompactSpace (sp14) :=
  propLogic54 _ _ _ Shared00.fact999 Shared02.fact667 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1036 : PrespectralSpace (sp14) :=
  propLogic54 _ _ _ Shared00.fact993 Shared02.fact659 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1037 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic39 _ _ _ Shared00.fact981 («conditional_rule.sum-coherent» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1038 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic39 _ _ _ Shared00.fact1000 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1039 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic37 _ _ _ Shared02.fact678 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1040 : ¬(Finite (sp14)) :=
  propLogic37 _ _ _ Shared02.fact664 («conditional_rule.sum-finite» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1041 : ¬(Countable (sp14)) :=
  propLogic37 _ _ _ Shared02.fact662 («conditional_rule.sum-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1042 : ¬(FirstCountableTopology (sp14)) :=
  propLogic37 _ _ _ Shared02.fact665 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1043 : ¬(SecondCountableTopology (sp14)) :=
  propLogic37 _ _ _ Shared02.fact669 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1044 : BaireSpace (sp14) :=
  propLogic54 _ _ _ Shared00.fact980 Shared02.fact653 («conditional_rule.sum-baire» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1045 : T0Space (sp14) :=
  propLogic54 _ _ _ Shared00.fact1002 Shared02.fact674 («conditional_rule.sum-t0» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1046 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic37 _ _ _ Shared02.fact829 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1047 : ¬(T1Space (sp54)) :=
  propLogic37 _ _ _ Shared02.fact836 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1048 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic37 _ _ _ Shared02.fact824 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1049 : ¬(T2Space (sp54)) :=
  propLogic37 _ _ _ Shared02.fact838 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1050 : TopologyByExample.DSpace (sp54) :=
  propLogic54 _ _ _ Shared02.fact444 Shared02.fact821 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1051 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic54 _ _ _ Shared02.fact452 Shared02.fact840 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1052 : TopologyByExample.SoberSpace (sp54) :=
  propLogic54 _ _ _ Shared02.fact450 Shared02.fact828 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1053 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic39 _ _ _ Shared02.fact425 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1054 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic39 _ _ _ Shared02.fact448 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1055 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic39 _ _ _ Shared02.fact428 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1056 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic39 _ _ _ Shared02.fact427 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1057 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic54 _ _ _ Shared02.fact440 Shared02.fact818 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1058 : ¬(CompactSpace (sp54)) :=
  propLogic39 _ _ _ Shared02.fact433 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1059 : LocallyCompactSpace (sp54) :=
  propLogic54 _ _ _ Shared02.fact438 Shared02.fact825 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1060 : PrespectralSpace (sp54) :=
  propLogic54 _ _ _ Shared02.fact439 Shared02.fact815 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1061 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic37 _ _ _ Shared02.fact811 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1062 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic39 _ _ _ Shared02.fact447 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1063 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic37 _ _ _ Shared02.fact844 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1064 : ¬(Finite (sp54)) :=
  propLogic39 _ _ _ Shared02.fact445 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1065 : ¬(Countable (sp54)) :=
  propLogic39 _ _ _ Shared02.fact443 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1066 : ¬(FirstCountableTopology (sp54)) :=
  propLogic37 _ _ _ Shared02.fact822 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1067 : ¬(SecondCountableTopology (sp54)) :=
  propLogic39 _ _ _ Shared02.fact449 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1068 : BaireSpace (sp54) :=
  propLogic54 _ _ _ Shared02.fact430 Shared02.fact809 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1069 : T0Space (sp54) :=
  propLogic54 _ _ _ Shared02.fact451 Shared02.fact830 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1070 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic37 _ _ _ fact284 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1071 : ¬(T1Space (sp16)) :=
  propLogic37 _ _ _ fact286 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1072 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic37 _ _ _ fact288 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1073 : ¬(T2Space (sp16)) :=
  propLogic37 _ _ _ fact290 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1074 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic37 _ _ _ fact292 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1075 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic37 _ _ _ fact294 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1076 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic37 _ _ _ fact296 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1077 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic37 _ _ _ fact298 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1078 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic37 _ _ _ fact10 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1079 : TopologyByExample.BSpace (sp16) :=
  propLogic54 _ _ _ Shared01.fact921 fact461 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1080 : TopologyByExample.CSpace (sp16) :=
  propLogic54 _ _ _ Shared03.fact1187 fact14 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1081 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic54 _ _ _ Shared01.fact938 fact18 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1082 : ¬(CompactSpace (sp16)) :=
  propLogic39 _ _ _ Shared01.fact931 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1083 : LocallyCompactSpace (sp16) :=
  propLogic54 _ _ _ Shared01.fact943 fact22 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1084 : PrespectralSpace (sp16) :=
  propLogic54 _ _ _ Shared01.fact934 fact471 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1085 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic39 _ _ _ Shared03.fact1165 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1086 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic39 _ _ _ Shared01.fact945 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1087 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic37 _ _ _ fact311 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1088 : ¬(Finite (sp16)) :=
  propLogic37 _ _ _ fact313 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1089 : ¬(Countable (sp16)) :=
  propLogic37 _ _ _ fact315 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1090 : ¬(FirstCountableTopology (sp16)) :=
  propLogic37 _ _ _ fact32 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1091 : ¬(SecondCountableTopology (sp16)) :=
  propLogic37 _ _ _ fact35 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1092 : BaireSpace (sp16) :=
  propLogic54 _ _ _ Shared01.fact928 fact979 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1093 : T0Space (sp16) :=
  propLogic54 _ _ _ Shared03.fact1207 fact39 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp55)))
private theorem fact1094 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic30 _ _ _ fact982 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1095 : ¬(T1Space (sp23)) :=
  propLogic30 _ _ _ fact984 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1096 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic30 _ _ _ fact986 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1097 : ¬(T2Space (sp23)) :=
  propLogic30 _ _ _ fact988 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1098 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic30 _ _ _ fact847 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1099 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic30 _ _ _ fact849 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1100 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic30 _ _ _ fact851 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1101 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic30 _ _ _ fact993 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1102 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic32 _ _ _ Shared02.fact1204 fact854 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1103 : TopologyByExample.BSpace (sp41) :=
  propLogic54 _ _ _ Shared00.fact506 fact202 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact1104 : TopologyByExample.BSpace (sp23) :=
  propLogic32 _ _ _ Shared03.fact1185 fact1103 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1105 : TopologyByExample.CSpace (sp23) :=
  propLogic32 _ _ _ Shared03.fact1186 fact857 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1106 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic32 _ _ _ Shared01.fact937 fact859 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1107 : ¬(CompactSpace (sp23)) :=
  propLogic27 _ _ _ Shared01.fact930 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1108 : LocallyCompactSpace (sp23) :=
  propLogic32 _ _ _ Shared01.fact925 fact862 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1109 : PrespectralSpace (sp41) :=
  propLogic54 _ _ _ Shared01.fact1218 fact213 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact1110 : PrespectralSpace (sp23) :=
  propLogic32 _ _ _ Shared01.fact933 fact1109 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1111 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic30 _ _ _ fact865 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1112 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic27 _ _ _ Shared01.fact944 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1113 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic30 _ _ _ fact1006 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1114 : ¬(Finite (sp23)) :=
  propLogic27 _ _ _ Shared01.fact929 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1115 : ¬(Countable (sp23)) :=
  propLogic27 _ _ _ Shared03.fact1196 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1116 : ¬(FirstCountableTopology (sp23)) :=
  propLogic30 _ _ _ fact871 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1117 : ¬(SecondCountableTopology (sp23)) :=
  propLogic27 _ _ _ Shared03.fact1197 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1118 : BaireSpace (sp23) :=
  propLogic32 _ _ _ Shared02.fact1173 fact875 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1119 : T0Space (sp23) :=
  propLogic32 _ _ _ Shared03.fact1206 fact877 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact1120 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic30 _ _ _ fact43 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1121 : ¬(T1Space (sp51)) :=
  propLogic30 _ _ _ fact45 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1122 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic30 _ _ _ fact47 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1123 : ¬(T2Space (sp51)) :=
  propLogic30 _ _ _ fact49 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1124 : TopologyByExample.DSpace (sp51) :=
  propLogic32 _ _ _ Shared03.fact1190 fact57 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1125 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic32 _ _ _ Shared01.fact927 fact889 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1126 : TopologyByExample.SoberSpace (sp51) :=
  propLogic32 _ _ _ Shared01.fact947 fact892 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1127 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic30 _ _ _ fact54 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1128 : TopologyByExample.ScottTopologySpace (sp51) :=
  propLogic32 _ _ _ Shared02.fact1204 fact58 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1129 : TopologyByExample.BSpace (sp51) :=
  propLogic32 _ _ _ Shared03.fact1185 fact202 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1130 : TopologyByExample.CSpace (sp51) :=
  propLogic32 _ _ _ Shared03.fact1186 fact56 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1131 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic32 _ _ _ Shared01.fact937 fact62 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1132 : ¬(CompactSpace (sp51)) :=
  propLogic27 _ _ _ Shared01.fact930 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1133 : LocallyCompactSpace (sp51) :=
  propLogic32 _ _ _ Shared01.fact925 fact65 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1134 : PrespectralSpace (sp51) :=
  propLogic32 _ _ _ Shared01.fact933 fact213 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1135 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic30 _ _ _ fact68 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1136 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic27 _ _ _ Shared01.fact944 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1137 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic30 _ _ _ fact72 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1138 : ¬(Finite (sp51)) :=
  propLogic27 _ _ _ Shared01.fact929 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1139 : ¬(Countable (sp51)) :=
  propLogic27 _ _ _ Shared03.fact1196 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1140 : ¬(FirstCountableTopology (sp51)) :=
  propLogic30 _ _ _ fact78 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1141 : ¬(SecondCountableTopology (sp51)) :=
  propLogic27 _ _ _ Shared03.fact1197 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1142 : BaireSpace (sp51) :=
  propLogic32 _ _ _ Shared02.fact1173 fact874 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1143 : T0Space (sp51) :=
  propLogic32 _ _ _ Shared03.fact1206 fact83 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact1144 : TopologyByExample.TDSpace (sp69) :=
  propLogic40 _ _ _ Shared03.fact597 fact781 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1145 : ¬(T1Space (sp69)) :=
  have _h2449 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h2450 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic39 _ _ _ Shared03.fact598 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1146 : ¬(TopologyByExample.KCSpace (sp69)) :=
  have _h2453 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h2454 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic109 _ _ _ Shared03.fact590 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1147 : ¬(T2Space (sp69)) :=
  have _h2457 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h2458 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic39 _ _ _ Shared03.fact599 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1148 : TopologyByExample.DSpace (sp69) :=
  propLogic40 _ _ _ Shared03.fact586 fact788 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1149 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic40 _ _ _ Shared03.fact600 fact790 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1150 : TopologyByExample.SoberSpace (sp69) :=
  propLogic40 _ _ _ Shared03.fact596 fact792 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1151 : ¬(AlexandrovDiscrete (sp69)) :=
  have _h2467 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h2468 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic37 _ _ _ fact932 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1152 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  have _h2471 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h2472 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic42 _ _ _ _ _ fact934 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1153 : ¬(TopologyByExample.BSpace (sp69)) :=
  have _h2475 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h2476 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic37 _ _ _ fact937 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1154 : ¬(TopologyByExample.CSpace (sp69)) :=
  have _h2479 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h2480 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic37 _ _ _ fact936 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1155 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic40 _ _ _ Shared03.fact122 fact798 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1156 : CompactSpace (sp69) :=
  propLogic40 _ _ _ Shared03.fact111 fact941 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1157 : LocallyCompactSpace (sp69) :=
  propLogic40 _ _ _ Shared03.fact121 fact801 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1158 : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic21 _ _ _ Shared02.fact436 Shared02.fact435 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1159 : PrespectralSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic40 _ _ _ fact1158 fact801 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1160 : PrespectralSpace (sp69) :=
  propLogic40 _ _ _ Shared03.fact584 fact1159 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1161 : ¬(TopologyByExample.CoherentSpace (sp69)) :=
  have _h2495 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h2496 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic38 _ _ _ _ _ Shared03.fact105 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1162 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  have _h2499 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h2500 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic37 _ _ _ fact946 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1163 : ¬(ZeroDimensionalSpace (sp69)) :=
  have _h2503 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h2504 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic39 _ _ _ Shared03.fact601 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1164 : ¬(Finite (sp69)) :=
  have _h2507 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h2508 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic37 _ _ _ fact949 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1165 : ¬(Countable (sp69)) :=
  have _h2511 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h2512 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic37 _ _ _ fact951 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1166 : ¬(FirstCountableTopology (sp69)) :=
  have _h2515 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  propLogic16 _ _ fact812 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1167 : ¬(SecondCountableTopology (sp69)) :=
  have _h2518 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  propLogic16 _ _ fact814 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1168 : BaireSpace (sp69) :=
  have _h2521 : Nonempty TopologyByExample.PosetTwoZeros := condition42
  have _h2522 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition785
  propLogic67 _ _ _ _ _ _ _ Shared03.fact582 fact801 fact790 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1169 : T0Space (sp69) :=
  propLogic40 _ _ _ Shared03.fact176 fact817 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1170 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic30 _ _ _ fact284 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact1171 : ¬(T1Space (sp32)) :=
  propLogic27 _ _ _ Shared03.fact598 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact1172 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic27 _ _ _ Shared03.fact590 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact1173 : ¬(T2Space (sp32)) :=
  propLogic27 _ _ _ Shared03.fact599 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact1174 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic30 _ _ _ fact292 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact1175 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic30 _ _ _ fact294 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact1176 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic30 _ _ _ fact296 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact1177 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic30 _ _ _ fact298 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact1178 : TopologyByExample.BSpace (sp32) :=
  propLogic32 _ _ _ Shared03.fact581 fact461 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact1179 : CompactSpace (sp32) :=
  propLogic32 _ _ _ Shared03.fact111 fact543 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact1180 : PrespectralSpace (sp32) :=
  propLogic32 _ _ _ Shared03.fact584 fact471 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact1181 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic27 _ _ _ Shared03.fact158 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact1182 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic27 _ _ _ Shared03.fact601 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact1183 : ¬(Finite (sp32)) :=
  propLogic27 _ _ _ Shared03.fact587 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact1184 : ¬(Countable (sp32)) :=
  propLogic30 _ _ _ fact315 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact1185 : BaireSpace (sp32) :=
  propLogic32 _ _ _ Shared03.fact582 fact979 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp55)))
private theorem fact1186 : ¬(T1Space (sp40)) :=
  propLogic37 _ _ _ Shared02.fact130 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1187 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic37 _ _ _ Shared02.fact115 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1188 : ¬(T2Space (sp40)) :=
  propLogic37 _ _ _ Shared02.fact131 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1189 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic54 _ _ _ Shared03.fact1301 Shared02.fact103 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1190 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic37 _ _ _ Shared02.fact118 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1191 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic37 _ _ _ Shared02.fact133 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1192 : ¬(Finite (sp40)) :=
  propLogic37 _ _ _ Shared02.fact112 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1193 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic31 _ _ fact714 («conditional_rule.open-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1194 : Nonempty (sp40) := by
  have h2576 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition595
  let : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := h2576
  have h2575 : Nonempty (sp40) := inferInstance
  exact h2575
private theorem fact1195 : ¬(T1Space (sp20)) :=
  have _h2577 : Nonempty (sp40) := condition1194
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact1196 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h2580 : Nonempty (sp40) := condition1194
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact1197 : ¬(T2Space (sp20)) :=
  have _h2583 : Nonempty (sp40) := condition1194
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact1198 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic31 _ _ fact719 («conditional_rule.open-extension-d-space» (X := (sp40)))
private theorem fact1199 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic31 _ _ fact721 («conditional_rule.open-extension-well-filtered» (X := (sp40)))
private theorem fact1200 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic31 _ _ fact723 («conditional_rule.open-extension-sober» (X := (sp40)))
private theorem fact1201 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic31 _ _ fact725 («conditional_rule.open-extension-alexandrov» (X := (sp40)))
private theorem fact1202 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic33 _ _ fact727 («conditional_rule.open-extension-scott» (X := (sp40)))
private theorem fact1203 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic31 _ _ fact729 («conditional_rule.open-extension-b-space» (X := (sp40)))
private theorem fact1204 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic31 _ _ fact731 («conditional_rule.open-extension-c-space» (X := (sp40)))
private theorem fact1205 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic31 _ _ fact733 («conditional_rule.open-extension-core-compact» (X := (sp40)))
private theorem fact1206 : CompactSpace (sp20) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp40)))
private theorem fact1207 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic31 _ _ fact737 («conditional_rule.open-extension-locally-compact» (X := (sp40)))
private theorem fact1208 : ¬(PrespectralSpace (sp20)) :=
  propLogic31 _ _ fact739 («conditional_rule.open-extension-compact-open-basis» (X := (sp40)))
private theorem fact1209 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic33 _ _ fact1189 («conditional_rule.open-extension-coherent» (X := (sp40)))
private theorem fact1210 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic31 _ _ fact1190 («conditional_rule.open-extension-noetherian» (X := (sp40)))
private theorem fact1211 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h2612 : Nonempty (sp40) := condition1194
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1212 : ¬(Finite (sp20)) :=
  propLogic31 _ _ fact1192 («conditional_rule.open-extension-finite» (X := (sp40)))
private theorem fact1213 : ¬(Countable (sp20)) :=
  propLogic31 _ _ fact745 («conditional_rule.open-extension-countable» (X := (sp40)))
private theorem fact1214 : ¬(FirstCountableTopology (sp20)) :=
  propLogic31 _ _ fact747 («conditional_rule.open-extension-first-countable» (X := (sp40)))
private theorem fact1215 : ¬(SecondCountableTopology (sp20)) :=
  propLogic31 _ _ fact749 («conditional_rule.open-extension-second-countable» (X := (sp40)))
private theorem fact1216 : BaireSpace (sp20) :=
  propLogic33 _ _ fact751 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact1217 : T0Space (sp20) :=
  propLogic33 _ _ fact753 («conditional_rule.open-extension-t0» (X := (sp40)))
private theorem fact1218 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic31 _ _ fact285 («conditional_rule.closed-extension-t-d» (X := (sp30)))
private theorem fact1219 : ¬(T1Space (sp11)) :=
  have _h2629 : Nonempty (sp30) := condition346
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp30)))
private theorem fact1220 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2632 : Nonempty (sp30) := condition346
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp30)))
private theorem fact1221 : ¬(T2Space (sp11)) :=
  have _h2635 : Nonempty (sp30) := condition346
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp30)))
private theorem fact1222 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic31 _ _ fact293 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact1223 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic31 _ _ fact295 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact1224 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic31 _ _ fact297 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact1225 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic28 _ _ fact299 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact1226 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic36 _ _ _ fact300 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact1227 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic31 _ _ fact301 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact1228 : TopologyByExample.CSpace (sp11) :=
  propLogic33 _ _ fact302 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact1229 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic33 _ _ fact303 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact1230 : ¬(CompactSpace (sp11)) :=
  propLogic31 _ _ fact304 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact1231 : LocallyCompactSpace (sp11) :=
  propLogic33 _ _ fact305 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact1232 : ¬(PrespectralSpace (sp11)) :=
  propLogic31 _ _ fact306 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact1233 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic33 _ _ fact309 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact1234 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic31 _ _ fact310 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact1235 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2664 : Nonempty (sp30) := condition346
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact1236 : ¬(Finite (sp11)) :=
  propLogic31 _ _ fact314 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1237 : ¬(Countable (sp11)) :=
  propLogic31 _ _ fact316 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1238 : ¬(FirstCountableTopology (sp11)) :=
  propLogic31 _ _ fact317 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact1239 : ¬(SecondCountableTopology (sp11)) :=
  propLogic31 _ _ fact318 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1240 : BaireSpace (sp11) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1241 : T0Space (sp11) :=
  propLogic33 _ _ fact320 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1242 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic39 _ _ _ Shared01.fact1143 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1243 : ¬(T1Space (sp19)) :=
  propLogic39 _ _ _ Shared01.fact1145 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1244 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic39 _ _ _ Shared01.fact1137 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1245 : ¬(T2Space (sp19)) :=
  propLogic39 _ _ _ Shared01.fact1147 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1246 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic37 _ _ _ Shared03.fact1095 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1247 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic37 _ _ _ fact1246 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1248 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic37 _ _ _ Shared03.fact1107 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1249 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic37 _ _ _ fact1248 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1250 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic37 _ _ _ Shared03.fact1108 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1251 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic37 _ _ _ fact1250 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1252 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic39 _ _ _ Shared01.fact1110 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1253 : TopologyByExample.ScottTopologySpace (sp62) :=
  propLogic54 _ _ _ Shared03.fact388 Shared03.fact1235 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1254 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic54 _ _ _ Shared02.fact1205 fact1253 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1255 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic39 _ _ _ Shared01.fact1113 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1256 : TopologyByExample.CSpace (sp62) :=
  propLogic54 _ _ _ Shared03.fact376 Shared00.fact508 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1257 : TopologyByExample.CSpace (sp19) :=
  propLogic54 _ _ _ Shared01.fact1121 fact1256 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1258 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic54 _ _ _ fact17 Shared01.fact1226 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1259 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic54 _ _ _ Shared01.fact1128 fact1258 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1260 : ¬(CompactSpace (sp19)) :=
  propLogic39 _ _ _ Shared01.fact1125 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1261 : LocallyCompactSpace (sp62) :=
  propLogic54 _ _ _ Shared03.fact377 Shared01.fact1225 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1262 : LocallyCompactSpace (sp19) :=
  propLogic54 _ _ _ Shared01.fact1138 fact1261 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1263 : ¬(PrespectralSpace (sp19)) :=
  propLogic39 _ _ _ Shared01.fact1126 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1264 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic54 _ _ _ Shared03.fact383 Shared02.fact1185 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1265 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic54 _ _ _ Shared02.fact1183 fact1264 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1266 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic39 _ _ _ Shared01.fact1139 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1267 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic39 _ _ _ Shared01.fact1149 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1268 : ¬(Finite (sp19)) :=
  propLogic39 _ _ _ Shared01.fact1130 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1269 : ¬(Countable (sp19)) :=
  propLogic39 _ _ _ Shared01.fact1129 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1270 : ¬(FirstCountableTopology (sp62)) :=
  propLogic39 _ _ _ Shared03.fact373 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1271 : ¬(FirstCountableTopology (sp19)) :=
  propLogic37 _ _ _ fact1270 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1272 : ¬(SecondCountableTopology (sp19)) :=
  propLogic39 _ _ _ Shared02.fact1212 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1273 : BaireSpace (sp62) :=
  propLogic54 _ _ _ Shared03.fact381 Shared03.fact1090 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1274 : BaireSpace (sp19) :=
  propLogic54 _ _ _ Shared02.fact1174 fact1273 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1275 : T0Space (sp62) :=
  propLogic54 _ _ _ Shared03.fact391 Shared03.fact1106 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1276 : T0Space (sp19) :=
  propLogic54 _ _ _ Shared02.fact1220 fact1275 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp62)))
private theorem fact1277 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic37 _ _ _ Shared03.fact390 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1278 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic30 _ _ _ fact1277 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1279 : ¬(T1Space (sp60)) :=
  propLogic37 _ _ _ Shared03.fact392 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1280 : ¬(T1Space (sp45)) :=
  propLogic30 _ _ _ fact1279 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1281 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic37 _ _ _ Shared03.fact387 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1282 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic30 _ _ _ fact1281 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1283 : ¬(T2Space (sp60)) :=
  propLogic37 _ _ _ Shared03.fact393 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1284 : ¬(T2Space (sp45)) :=
  propLogic30 _ _ _ fact1283 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1285 : TopologyByExample.DSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact1216 Shared03.fact378 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1286 : TopologyByExample.DSpace (sp45) :=
  propLogic32 _ _ _ Shared03.fact1190 fact1285 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1287 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact1218 Shared03.fact380 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1288 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic32 _ _ _ Shared01.fact927 fact1287 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1289 : TopologyByExample.SoberSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact1217 Shared03.fact379 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1290 : TopologyByExample.SoberSpace (sp45) :=
  propLogic32 _ _ _ Shared01.fact947 fact1289 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1291 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic37 _ _ _ Shared03.fact374 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1292 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic30 _ _ _ fact1291 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1293 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact1314 Shared03.fact388 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1294 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic32 _ _ _ Shared02.fact1204 fact1293 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1295 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic39 _ _ _ Shared03.fact1367 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1296 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic30 _ _ _ fact1295 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1297 : TopologyByExample.CSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact1214 Shared03.fact376 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1298 : TopologyByExample.CSpace (sp45) :=
  propLogic32 _ _ _ Shared03.fact1186 fact1297 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1299 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact1368 fact17 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1300 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic32 _ _ _ Shared01.fact937 fact1299 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1301 : ¬(CompactSpace (sp45)) :=
  propLogic27 _ _ _ Shared01.fact930 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1302 : LocallyCompactSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact1215 Shared03.fact377 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1303 : LocallyCompactSpace (sp45) :=
  propLogic32 _ _ _ Shared01.fact925 fact1302 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1304 : ¬(PrespectralSpace (sp60)) :=
  propLogic39 _ _ _ Shared03.fact1366 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1305 : ¬(PrespectralSpace (sp45)) :=
  propLogic30 _ _ _ fact1304 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1306 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact1298 Shared03.fact383 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1307 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic32 _ _ _ Shared02.fact1182 fact1306 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1308 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic27 _ _ _ Shared01.fact944 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1309 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic37 _ _ _ Shared03.fact395 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1310 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic30 _ _ _ fact1309 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1311 : ¬(Finite (sp45)) :=
  propLogic27 _ _ _ Shared01.fact929 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1312 : ¬(Countable (sp45)) :=
  propLogic27 _ _ _ Shared03.fact1196 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1313 : ¬(FirstCountableTopology (sp60)) :=
  propLogic37 _ _ _ Shared03.fact373 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1314 : ¬(FirstCountableTopology (sp45)) :=
  propLogic30 _ _ _ fact1313 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1315 : ¬(SecondCountableTopology (sp45)) :=
  propLogic27 _ _ _ Shared03.fact1197 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1316 : BaireSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact1294 Shared03.fact381 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1317 : BaireSpace (sp45) :=
  propLogic32 _ _ _ Shared02.fact1173 fact1316 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1318 : T0Space (sp60) :=
  propLogic54 _ _ _ Shared03.fact1248 Shared03.fact391 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1319 : T0Space (sp45) :=
  propLogic32 _ _ _ Shared03.fact1206 fact1318 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp60)))
private theorem fact1320 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic30 _ _ _ fact284 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1321 : ¬(T1Space (sp28)) :=
  propLogic30 _ _ _ fact286 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1322 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic30 _ _ _ fact288 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1323 : ¬(T2Space (sp28)) :=
  propLogic30 _ _ _ fact290 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1324 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic30 _ _ _ fact292 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1325 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic30 _ _ _ fact294 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1326 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic30 _ _ _ fact296 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1327 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic30 _ _ _ fact298 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1328 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic30 _ _ _ fact10 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1329 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic27 _ _ _ Shared03.fact1367 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1330 : TopologyByExample.CSpace (sp28) :=
  propLogic32 _ _ _ Shared03.fact1214 fact14 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1331 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic32 _ _ _ Shared03.fact1368 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1332 : CompactSpace (sp28) :=
  propLogic32 _ _ _ Shared03.fact1283 fact543 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1333 : LocallyCompactSpace (sp28) :=
  propLogic32 _ _ _ Shared03.fact1215 fact22 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1334 : ¬(PrespectralSpace (sp28)) :=
  propLogic27 _ _ _ Shared03.fact1366 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1335 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic32 _ _ _ Shared03.fact1298 fact308 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1336 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic27 _ _ _ Shared03.fact1373 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1337 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic30 _ _ _ fact311 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1338 : ¬(Finite (sp28)) :=
  propLogic30 _ _ _ fact313 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1339 : ¬(Countable (sp28)) :=
  propLogic30 _ _ _ fact315 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1340 : ¬(FirstCountableTopology (sp28)) :=
  propLogic30 _ _ _ fact32 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1341 : ¬(SecondCountableTopology (sp28)) :=
  propLogic30 _ _ _ fact35 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1342 : BaireSpace (sp28) :=
  propLogic32 _ _ _ Shared03.fact1294 fact979 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1343 : T0Space (sp28) :=
  propLogic32 _ _ _ Shared03.fact1248 fact39 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp55)))
private theorem fact1344 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic39 _ _ _ Shared03.fact390 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1345 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic30 _ _ _ fact1344 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1346 : ¬(T1Space (sp62)) :=
  propLogic37 _ _ _ Shared03.fact1112 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1347 : ¬(T1Space (sp33)) :=
  propLogic30 _ _ _ fact1346 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1348 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic37 _ _ _ Shared03.fact1102 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1349 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic30 _ _ _ fact1348 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1350 : ¬(T2Space (sp62)) :=
  propLogic37 _ _ _ Shared03.fact1114 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1351 : ¬(T2Space (sp33)) :=
  propLogic30 _ _ _ fact1350 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1352 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic30 _ _ _ fact1246 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1353 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic30 _ _ _ fact1248 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1354 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic30 _ _ _ fact1250 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1355 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic39 _ _ _ Shared03.fact374 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1356 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic30 _ _ _ fact1355 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1357 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic32 _ _ _ Shared03.fact1314 fact1253 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1358 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic27 _ _ _ Shared03.fact1367 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1359 : TopologyByExample.CSpace (sp33) :=
  propLogic32 _ _ _ Shared03.fact1214 fact1256 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1360 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic32 _ _ _ Shared03.fact1368 fact1258 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1361 : CompactSpace (sp62) :=
  propLogic54 _ _ _ Shared03.fact384 Shared03.fact1282 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1362 : CompactSpace (sp33) :=
  propLogic32 _ _ _ Shared03.fact1283 fact1361 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1363 : LocallyCompactSpace (sp33) :=
  propLogic32 _ _ _ Shared03.fact1215 fact1261 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1364 : ¬(PrespectralSpace (sp33)) :=
  propLogic27 _ _ _ Shared03.fact1366 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1365 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic32 _ _ _ Shared03.fact1298 fact1264 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1366 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic27 _ _ _ Shared03.fact1373 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1367 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic37 _ _ _ Shared03.fact1118 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1368 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic30 _ _ _ fact1367 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1369 : ¬(Finite (sp62)) :=
  propLogic37 _ _ _ Shared03.fact1101 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1370 : ¬(Finite (sp33)) :=
  propLogic30 _ _ _ fact1369 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1371 : ¬(Countable (sp62)) :=
  propLogic39 _ _ _ Shared03.fact385 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1372 : ¬(Countable (sp33)) :=
  propLogic30 _ _ _ fact1371 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1373 : ¬(FirstCountableTopology (sp33)) :=
  propLogic30 _ _ _ fact1270 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1374 : ¬(SecondCountableTopology (sp62)) :=
  propLogic39 _ _ _ Shared03.fact389 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1375 : ¬(SecondCountableTopology (sp33)) :=
  propLogic30 _ _ _ fact1374 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1376 : BaireSpace (sp33) :=
  propLogic32 _ _ _ Shared03.fact1294 fact1273 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1377 : T0Space (sp33) :=
  propLogic32 _ _ _ Shared03.fact1248 fact1275 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp62)))
private theorem fact1378 : CompactSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact1283 Shared03.fact384 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1379 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic39 _ _ _ Shared03.fact1373 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1380 : ¬(Finite (sp60)) :=
  propLogic37 _ _ _ Shared03.fact386 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1381 : ¬(Countable (sp60)) :=
  propLogic37 _ _ _ Shared03.fact385 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1382 : ¬(SecondCountableTopology (sp60)) :=
  propLogic37 _ _ _ Shared03.fact389 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1383 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic30 _ _ _ Shared02.fact672 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1384 : ¬(T1Space (sp42)) :=
  propLogic30 _ _ _ Shared02.fact675 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1385 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic30 _ _ _ Shared02.fact666 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1386 : ¬(T2Space (sp42)) :=
  propLogic30 _ _ _ Shared02.fact676 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1387 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic30 _ _ _ Shared02.fact663 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1388 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic30 _ _ _ Shared02.fact677 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1389 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic30 _ _ _ Shared02.fact670 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1390 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic27 _ _ _ Shared02.fact425 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1391 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact448 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1392 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact428 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1393 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact427 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1394 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic32 _ _ _ Shared02.fact440 Shared02.fact661 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1395 : ¬(CompactSpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact433 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1396 : LocallyCompactSpace (sp42) :=
  propLogic32 _ _ _ Shared02.fact438 Shared02.fact667 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1397 : PrespectralSpace (sp42) :=
  propLogic32 _ _ _ Shared02.fact439 Shared02.fact659 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1398 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic32 _ _ _ Shared02.fact432 Shared02.fact656 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1399 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact447 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1400 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic30 _ _ _ Shared02.fact678 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1401 : ¬(Finite (sp42)) :=
  propLogic27 _ _ _ Shared02.fact445 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1402 : ¬(Countable (sp42)) :=
  propLogic27 _ _ _ Shared02.fact443 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1403 : ¬(FirstCountableTopology (sp42)) :=
  propLogic30 _ _ _ Shared02.fact665 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1404 : ¬(SecondCountableTopology (sp42)) :=
  propLogic27 _ _ _ Shared02.fact449 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1405 : BaireSpace (sp42) :=
  propLogic32 _ _ _ Shared02.fact430 Shared02.fact653 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1406 : T0Space (sp42) :=
  propLogic32 _ _ _ Shared02.fact451 Shared02.fact674 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1407 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic30 _ _ _ fact284 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1408 : ¬(T1Space (sp37)) :=
  propLogic30 _ _ _ fact286 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1409 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic30 _ _ _ fact288 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1410 : ¬(T2Space (sp37)) :=
  propLogic30 _ _ _ fact290 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1411 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic30 _ _ _ fact292 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1412 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic30 _ _ _ fact294 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1413 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic30 _ _ _ fact296 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1414 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic30 _ _ _ fact298 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1415 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic30 _ _ _ fact10 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1416 : TopologyByExample.BSpace (sp37) :=
  propLogic32 _ _ _ Shared03.fact1185 fact461 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1417 : TopologyByExample.CSpace (sp37) :=
  propLogic32 _ _ _ Shared03.fact1186 fact14 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1418 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic32 _ _ _ Shared01.fact937 fact18 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1419 : ¬(CompactSpace (sp37)) :=
  propLogic27 _ _ _ Shared01.fact930 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1420 : LocallyCompactSpace (sp37) :=
  propLogic32 _ _ _ Shared01.fact925 fact22 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1421 : PrespectralSpace (sp37) :=
  propLogic32 _ _ _ Shared01.fact933 fact471 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1422 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic32 _ _ _ Shared02.fact1182 fact308 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1423 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic27 _ _ _ Shared01.fact944 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1424 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic30 _ _ _ fact311 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1425 : ¬(Finite (sp37)) :=
  propLogic27 _ _ _ Shared01.fact929 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1426 : ¬(Countable (sp37)) :=
  propLogic27 _ _ _ Shared03.fact1196 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1427 : ¬(FirstCountableTopology (sp37)) :=
  propLogic30 _ _ _ fact32 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1428 : ¬(SecondCountableTopology (sp37)) :=
  propLogic27 _ _ _ Shared03.fact1197 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1429 : BaireSpace (sp37) :=
  propLogic32 _ _ _ Shared02.fact1173 fact979 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1430 : T0Space (sp37) :=
  propLogic32 _ _ _ Shared03.fact1206 fact39 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1431 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic30 _ _ _ fact1344 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1432 : ¬(T1Space (sp46)) :=
  propLogic30 _ _ _ fact1346 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1433 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic30 _ _ _ fact1348 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1434 : ¬(T2Space (sp46)) :=
  propLogic30 _ _ _ fact1350 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1435 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic30 _ _ _ fact1246 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1436 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic30 _ _ _ fact1248 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1437 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic30 _ _ _ fact1250 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1438 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic30 _ _ _ fact1355 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1439 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic32 _ _ _ Shared02.fact1204 fact1253 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1440 : TopologyByExample.BSpace (sp62) :=
  propLogic54 _ _ _ Shared03.fact375 Shared00.fact506 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1441 : TopologyByExample.BSpace (sp46) :=
  propLogic32 _ _ _ Shared03.fact1185 fact1440 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1442 : TopologyByExample.CSpace (sp46) :=
  propLogic32 _ _ _ Shared03.fact1186 fact1256 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1443 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic32 _ _ _ Shared01.fact937 fact1258 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1444 : ¬(CompactSpace (sp46)) :=
  propLogic27 _ _ _ Shared01.fact930 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1445 : LocallyCompactSpace (sp46) :=
  propLogic32 _ _ _ Shared01.fact925 fact1261 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1446 : PrespectralSpace (sp62) :=
  propLogic54 _ _ _ fact212 Shared01.fact1218 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1447 : PrespectralSpace (sp46) :=
  propLogic32 _ _ _ Shared01.fact933 fact1446 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1448 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic32 _ _ _ Shared02.fact1182 fact1264 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1449 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic27 _ _ _ Shared01.fact944 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1450 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic30 _ _ _ fact1367 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1451 : ¬(Finite (sp46)) :=
  propLogic27 _ _ _ Shared01.fact929 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1452 : ¬(Countable (sp46)) :=
  propLogic27 _ _ _ Shared03.fact1196 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1453 : ¬(FirstCountableTopology (sp46)) :=
  propLogic30 _ _ _ fact1270 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1454 : ¬(SecondCountableTopology (sp46)) :=
  propLogic27 _ _ _ Shared03.fact1197 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1455 : BaireSpace (sp46) :=
  propLogic32 _ _ _ Shared02.fact1173 fact1273 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1456 : T0Space (sp46) :=
  propLogic32 _ _ _ Shared03.fact1206 fact1275 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact1457 : ¬(TopologyByExample.TDSpace (sp72)) :=
  propLogic37 _ _ _ Shared03.fact390 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1458 : ¬(T1Space (sp72)) :=
  propLogic37 _ _ _ Shared03.fact392 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1459 : ¬(TopologyByExample.KCSpace (sp72)) :=
  propLogic37 _ _ _ Shared03.fact387 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1460 : ¬(T2Space (sp72)) :=
  propLogic37 _ _ _ Shared03.fact393 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1461 : TopologyByExample.DSpace (sp72) :=
  propLogic54 _ _ _ Shared03.fact1190 Shared03.fact378 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1462 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic54 _ _ _ Shared01.fact927 Shared03.fact380 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1463 : TopologyByExample.SoberSpace (sp72) :=
  propLogic54 _ _ _ Shared01.fact947 Shared03.fact379 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1464 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic37 _ _ _ Shared03.fact374 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1465 : TopologyByExample.ScottTopologySpace (sp72) :=
  propLogic54 _ _ _ Shared02.fact1204 Shared03.fact388 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1466 : TopologyByExample.BSpace (sp72) :=
  propLogic54 _ _ _ Shared03.fact1185 Shared03.fact375 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1467 : TopologyByExample.CSpace (sp72) :=
  propLogic54 _ _ _ Shared03.fact1186 Shared03.fact376 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1468 : TopologyByExample.CoreCompactSpace (sp72) :=
  propLogic54 _ _ _ Shared01.fact937 fact17 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1469 : ¬(CompactSpace (sp72)) :=
  propLogic39 _ _ _ Shared01.fact930 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1470 : LocallyCompactSpace (sp72) :=
  propLogic54 _ _ _ Shared01.fact925 Shared03.fact377 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1471 : PrespectralSpace (sp72) :=
  propLogic54 _ _ _ Shared01.fact933 fact212 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1472 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic54 _ _ _ Shared02.fact1182 Shared03.fact383 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1473 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic39 _ _ _ Shared01.fact944 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1474 : ¬(ZeroDimensionalSpace (sp72)) :=
  propLogic37 _ _ _ Shared03.fact395 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1475 : ¬(Finite (sp72)) :=
  propLogic39 _ _ _ Shared01.fact929 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1476 : ¬(Countable (sp72)) :=
  propLogic39 _ _ _ Shared03.fact1196 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1477 : ¬(FirstCountableTopology (sp72)) :=
  propLogic37 _ _ _ Shared03.fact373 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1478 : ¬(SecondCountableTopology (sp72)) :=
  propLogic39 _ _ _ Shared03.fact1197 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1479 : BaireSpace (sp72) :=
  propLogic54 _ _ _ Shared02.fact1173 Shared03.fact381 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1480 : T0Space (sp72) :=
  propLogic54 _ _ _ Shared03.fact1206 Shared03.fact391 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1481 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic30 _ _ _ fact284 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1482 : ¬(T1Space (sp15)) :=
  propLogic27 _ _ _ Shared01.fact308 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1483 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic27 _ _ _ Shared01.fact288 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1484 : ¬(T2Space (sp15)) :=
  propLogic27 _ _ _ Shared01.fact310 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1485 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic30 _ _ _ fact292 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1486 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic30 _ _ _ fact294 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1487 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic30 _ _ _ fact296 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1488 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic30 _ _ _ fact298 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1489 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic30 _ _ _ fact10 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1490 : TopologyByExample.BSpace (sp15) :=
  propLogic32 _ _ _ Shared01.fact250 fact461 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1491 : TopologyByExample.CSpace (sp15) :=
  propLogic32 _ _ _ Shared01.fact260 fact14 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1492 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic32 _ _ _ Shared01.fact273 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1493 : CompactSpace (sp15) :=
  propLogic32 _ _ _ Shared01.fact264 fact543 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1494 : LocallyCompactSpace (sp15) :=
  propLogic32 _ _ _ Shared01.fact289 fact22 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1495 : PrespectralSpace (sp15) :=
  propLogic32 _ _ _ Shared01.fact268 fact471 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1496 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic32 _ _ _ Shared01.fact261 fact308 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1497 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic27 _ _ _ Shared01.fact277 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1498 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic27 _ _ _ Shared01.fact321 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1499 : ¬(Finite (sp15)) :=
  propLogic27 _ _ _ Shared01.fact278 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1500 : ¬(Countable (sp15)) :=
  propLogic27 _ _ _ Shared01.fact275 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1501 : ¬(FirstCountableTopology (sp15)) :=
  propLogic30 _ _ _ fact32 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1502 : ¬(SecondCountableTopology (sp15)) :=
  propLogic27 _ _ _ Shared01.fact295 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1503 : BaireSpace (sp15) :=
  propLogic32 _ _ _ Shared01.fact257 fact979 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1504 : T0Space (sp15) :=
  propLogic32 _ _ _ Shared01.fact307 fact39 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1505 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic30 _ _ _ fact1344 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1506 : ¬(T1Space (sp21)) :=
  propLogic27 _ _ _ Shared01.fact308 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1507 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic27 _ _ _ Shared01.fact288 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1508 : ¬(T2Space (sp21)) :=
  propLogic27 _ _ _ Shared01.fact310 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1509 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic30 _ _ _ fact1246 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1510 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic30 _ _ _ fact1248 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1511 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic30 _ _ _ fact1250 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1512 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic30 _ _ _ fact1355 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1513 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic32 _ _ _ Shared01.fact293 fact1253 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1514 : TopologyByExample.BSpace (sp21) :=
  propLogic32 _ _ _ Shared01.fact250 fact1440 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1515 : TopologyByExample.CSpace (sp21) :=
  propLogic32 _ _ _ Shared01.fact260 fact1256 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1516 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic32 _ _ _ Shared01.fact273 fact1258 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1517 : CompactSpace (sp21) :=
  propLogic32 _ _ _ Shared01.fact264 fact1361 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1518 : LocallyCompactSpace (sp21) :=
  propLogic32 _ _ _ Shared01.fact289 fact1261 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1519 : PrespectralSpace (sp21) :=
  propLogic32 _ _ _ Shared01.fact268 fact1446 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1520 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic32 _ _ _ Shared01.fact261 fact1264 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1521 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic27 _ _ _ Shared01.fact277 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1522 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic27 _ _ _ Shared01.fact321 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1523 : ¬(Finite (sp21)) :=
  propLogic27 _ _ _ Shared01.fact278 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1524 : ¬(Countable (sp21)) :=
  propLogic27 _ _ _ Shared01.fact275 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1525 : ¬(FirstCountableTopology (sp21)) :=
  propLogic30 _ _ _ fact1270 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1526 : ¬(SecondCountableTopology (sp21)) :=
  propLogic27 _ _ _ Shared01.fact295 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1527 : BaireSpace (sp21) :=
  propLogic32 _ _ _ Shared01.fact257 fact1273 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1528 : T0Space (sp21) :=
  propLogic32 _ _ _ Shared01.fact307 fact1275 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact1529 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic37 _ _ _ Shared03.fact390 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1530 : ¬(T1Space (sp49)) :=
  propLogic39 _ _ _ Shared01.fact308 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1531 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic39 _ _ _ Shared01.fact288 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1532 : ¬(T2Space (sp49)) :=
  propLogic39 _ _ _ Shared01.fact310 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1533 : TopologyByExample.DSpace (sp49) :=
  propLogic54 _ _ _ Shared01.fact276 Shared03.fact378 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1534 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic54 _ _ _ Shared01.fact314 Shared03.fact380 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1535 : TopologyByExample.SoberSpace (sp49) :=
  propLogic54 _ _ _ Shared01.fact301 Shared03.fact379 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1536 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic37 _ _ _ Shared03.fact374 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1537 : TopologyByExample.ScottTopologySpace (sp49) :=
  propLogic54 _ _ _ Shared01.fact293 Shared03.fact388 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1538 : TopologyByExample.BSpace (sp49) :=
  propLogic54 _ _ _ Shared01.fact250 Shared03.fact375 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1539 : TopologyByExample.CSpace (sp49) :=
  propLogic54 _ _ _ Shared01.fact260 Shared03.fact376 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1540 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic54 _ _ _ Shared01.fact273 fact17 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1541 : CompactSpace (sp49) :=
  propLogic54 _ _ _ Shared01.fact264 Shared03.fact384 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1542 : LocallyCompactSpace (sp49) :=
  propLogic54 _ _ _ Shared01.fact289 Shared03.fact377 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1543 : PrespectralSpace (sp49) :=
  propLogic54 _ _ _ Shared01.fact268 fact212 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1544 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic54 _ _ _ Shared01.fact261 Shared03.fact383 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1545 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic39 _ _ _ Shared01.fact277 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1546 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic39 _ _ _ Shared01.fact321 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1547 : ¬(Finite (sp49)) :=
  propLogic39 _ _ _ Shared01.fact278 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1548 : ¬(Countable (sp49)) :=
  propLogic39 _ _ _ Shared01.fact275 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1549 : ¬(FirstCountableTopology (sp49)) :=
  propLogic37 _ _ _ Shared03.fact373 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1550 : ¬(SecondCountableTopology (sp49)) :=
  propLogic39 _ _ _ Shared01.fact295 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1551 : BaireSpace (sp49) :=
  propLogic54 _ _ _ Shared01.fact257 Shared03.fact381 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1552 : T0Space (sp49) :=
  propLogic54 _ _ _ Shared01.fact307 Shared03.fact391 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1553 : TopologicalSpace.NoetherianSpace (sp62) :=
  propLogic54 _ _ _ Shared03.fact382 Shared03.fact1100 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1554 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic37 _ _ _ Shared03.fact172 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1555 : ¬(T1Space (sp39)) :=
  propLogic39 _ _ _ Shared02.fact473 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1556 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic39 _ _ _ Shared02.fact467 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1557 : ¬(T2Space (sp39)) :=
  propLogic39 _ _ _ Shared02.fact474 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1558 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic39 _ _ _ Shared03.fact1307 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1559 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic39 _ _ _ Shared03.fact1323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1560 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic39 _ _ _ Shared03.fact1324 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1561 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic37 _ _ _ Shared03.fact838 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1562 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic54 _ _ _ Shared03.fact1315 Shared03.fact847 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1563 : TopologyByExample.BSpace (sp39) :=
  propLogic54 _ _ _ Shared02.fact454 Shared03.fact839 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1564 : TopologyByExample.CSpace (sp39) :=
  propLogic54 _ _ _ Shared02.fact456 Shared03.fact841 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1565 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic54 _ _ _ Shared02.fact462 Shared03.fact127 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1566 : CompactSpace (sp39) :=
  propLogic54 _ _ _ Shared03.fact1304 Shared03.fact114 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1567 : LocallyCompactSpace (sp39) :=
  propLogic54 _ _ _ Shared02.fact461 Shared03.fact154 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1568 : PrespectralSpace (sp39) :=
  propLogic54 _ _ _ Shared02.fact460 Shared03.fact842 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1569 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic37 _ _ _ Shared03.fact108 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1570 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic37 _ _ _ Shared03.fact159 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1571 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic39 _ _ _ Shared02.fact476 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1572 : ¬(Finite (sp39)) :=
  propLogic39 _ _ _ Shared02.fact465 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1573 : ¬(Countable (sp39)) :=
  propLogic39 _ _ _ Shared03.fact1319 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1574 : FirstCountableTopology (sp39) :=
  propLogic54 _ _ _ Shared03.fact1311 Shared03.fact845 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1575 : ¬(SecondCountableTopology (sp39)) :=
  propLogic39 _ _ _ Shared03.fact1320 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1576 : BaireSpace (sp39) :=
  propLogic54 _ _ _ Shared03.fact1295 Shared03.fact840 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1577 : T0Space (sp39) :=
  propLogic54 _ _ _ Shared03.fact1318 Shared03.fact178 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1578 : TopologyByExample.TDSpace (sp64) :=
  propLogic54 _ _ _ Shared03.fact597 fact633 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1579 : ¬(T1Space (sp64)) :=
  propLogic37 _ _ _ Shared02.fact473 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1580 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic37 _ _ _ Shared02.fact467 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1581 : ¬(T2Space (sp64)) :=
  propLogic37 _ _ _ Shared02.fact474 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1582 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic37 _ _ _ Shared03.fact1307 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1583 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic37 _ _ _ Shared03.fact1323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1584 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic37 _ _ _ Shared03.fact1324 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1585 : AlexandrovDiscrete (sp64) :=
  propLogic54 _ _ _ Shared03.fact120 Shared03.fact1310 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1586 : TopologyByExample.ScottTopologySpace (sp64) :=
  propLogic54 _ _ _ Shared03.fact594 Shared03.fact1315 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1587 : TopologyByExample.BSpace (sp64) :=
  propLogic54 _ _ _ Shared03.fact581 Shared02.fact454 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1588 : TopologyByExample.CSpace (sp64) :=
  propLogic54 _ _ _ Shared03.fact583 Shared02.fact456 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1589 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic54 _ _ _ Shared03.fact122 Shared02.fact462 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1590 : CompactSpace (sp64) :=
  propLogic54 _ _ _ Shared03.fact111 Shared03.fact1304 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1591 : LocallyCompactSpace (sp64) :=
  propLogic54 _ _ _ Shared03.fact121 Shared02.fact461 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1592 : PrespectralSpace (sp64) :=
  propLogic54 _ _ _ Shared03.fact584 Shared02.fact460 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1593 : ¬(TopologyByExample.CoherentSpace (sp64)) :=
  propLogic39 _ _ _ Shared03.fact105 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1594 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic39 _ _ _ Shared03.fact158 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1595 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic37 _ _ _ Shared02.fact476 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1596 : ¬(Finite (sp64)) :=
  propLogic37 _ _ _ Shared02.fact465 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1597 : ¬(Countable (sp64)) :=
  propLogic37 _ _ _ Shared03.fact1319 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1598 : FirstCountableTopology (sp64) :=
  propLogic54 _ _ _ Shared03.fact588 Shared03.fact1311 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1599 : ¬(SecondCountableTopology (sp64)) :=
  propLogic37 _ _ _ Shared03.fact1320 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1600 : BaireSpace (sp64) :=
  propLogic54 _ _ _ Shared03.fact582 Shared03.fact1295 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1601 : T0Space (sp64) :=
  propLogic54 _ _ _ Shared03.fact176 Shared03.fact1318 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1602 : TopologyByExample.TDSpace (sp73) :=
  propLogic20 _ _ Shared02.fact426 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1603 : Nonempty TopologyByExample.OmegaOne := by
  have h3401 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h3401
private theorem fact1604 : ¬(T1Space (sp73)) :=
  have _h3402 : Nonempty TopologyByExample.OmegaOne := condition1603
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.OmegaOne)))
private theorem fact1605 : ¬(TopologyByExample.KCSpace (sp73)) :=
  have _h3405 : Nonempty TopologyByExample.OmegaOne := condition1603
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1606 : ¬(T2Space (sp73)) :=
  have _h3408 : Nonempty TopologyByExample.OmegaOne := condition1603
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact1607 : TopologyByExample.DSpace (sp73) :=
  propLogic20 _ _ Shared02.fact444 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1608 : TopologyByExample.WellFilteredSpace (sp73) :=
  propLogic20 _ _ Shared02.fact452 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OmegaOne)))
private theorem fact1609 : TopologyByExample.SoberSpace (sp73) :=
  propLogic20 _ _ Shared02.fact450 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OmegaOne)))
private theorem fact1610 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic16 _ _ Shared02.fact425 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OmegaOne)))
private theorem fact1611 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  propLogic107 _ _ _ Shared02.fact448 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OmegaOne)))
private theorem fact1612 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic15 _ _ Shared02.fact428 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1613 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic15 _ _ Shared02.fact427 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1614 : TopologyByExample.CoreCompactSpace (sp73) :=
  propLogic20 _ _ Shared02.fact440 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1615 : ¬(CompactSpace (sp73)) :=
  propLogic15 _ _ Shared02.fact433 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1616 : LocallyCompactSpace (sp73) :=
  propLogic20 _ _ Shared02.fact438 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1617 : PrespectralSpace (sp73) :=
  propLogic20 _ _ Shared02.fact439 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OmegaOne)))
private theorem fact1618 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic20 _ _ Shared02.fact432 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OmegaOne)))
private theorem fact1619 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic15 _ _ Shared02.fact447 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OmegaOne)))
private theorem fact1620 : ¬(ZeroDimensionalSpace (sp73)) :=
  have _h3437 : Nonempty TopologyByExample.OmegaOne := condition1603
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
private theorem fact1621 : ¬(Finite (sp73)) :=
  propLogic15 _ _ Shared02.fact445 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OmegaOne)))
private theorem fact1622 : ¬(Countable (sp73)) :=
  propLogic15 _ _ Shared02.fact443 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1623 : FirstCountableTopology (sp73) :=
  propLogic20 _ _ Shared02.fact446 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1624 : ¬(SecondCountableTopology (sp73)) :=
  propLogic15 _ _ Shared02.fact449 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1625 : BaireSpace (sp73) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OmegaOne)))
private theorem fact1626 : T0Space (sp73) :=
  propLogic20 _ _ Shared02.fact451 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OmegaOne)))
private theorem fact1627 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic39 _ _ _ Shared00.fact692 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1628 : ¬(T1Space (sp59)) :=
  propLogic37 _ _ _ Shared02.fact473 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1629 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic37 _ _ _ Shared02.fact467 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1630 : ¬(T2Space (sp59)) :=
  propLogic37 _ _ _ Shared02.fact474 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1631 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic37 _ _ _ Shared03.fact1307 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1632 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic37 _ _ _ Shared03.fact1323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1633 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic37 _ _ _ Shared03.fact1324 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1634 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic39 _ _ _ Shared00.fact678 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1635 : TopologyByExample.ScottTopologySpace (sp59) :=
  propLogic54 _ _ _ Shared00.fact697 Shared03.fact1315 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1636 : TopologyByExample.BSpace (sp59) :=
  propLogic54 _ _ _ Shared00.fact679 Shared02.fact454 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1637 : TopologyByExample.CSpace (sp59) :=
  propLogic54 _ _ _ Shared00.fact680 Shared02.fact456 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1638 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic54 _ _ _ Shared00.fact689 Shared02.fact462 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1639 : CompactSpace (sp59) :=
  propLogic54 _ _ _ Shared00.fact687 Shared03.fact1304 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1640 : LocallyCompactSpace (sp59) :=
  propLogic54 _ _ _ Shared00.fact681 Shared02.fact461 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1641 : PrespectralSpace (sp59) :=
  propLogic54 _ _ _ Shared00.fact688 Shared02.fact460 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1642 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic54 _ _ _ Shared00.fact686 Shared03.fact1301 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1643 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic39 _ _ _ Shared00.fact696 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1644 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic37 _ _ _ Shared02.fact476 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1645 : ¬(Finite (sp59)) :=
  propLogic37 _ _ _ Shared02.fact465 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1646 : ¬(Countable (sp59)) :=
  propLogic37 _ _ _ Shared03.fact1319 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1647 : FirstCountableTopology (sp59) :=
  propLogic54 _ _ _ Shared00.fact691 Shared03.fact1311 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1648 : ¬(SecondCountableTopology (sp59)) :=
  propLogic37 _ _ _ Shared03.fact1320 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1649 : BaireSpace (sp59) :=
  propLogic54 _ _ _ Shared00.fact685 Shared03.fact1295 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1650 : T0Space (sp59) :=
  propLogic54 _ _ _ Shared00.fact675 Shared03.fact1318 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1651 : TopologyByExample.TDSpace (sp52) :=
  propLogic33 _ _ fact634 («conditional_rule.closed-extension-t-d» (X := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1652 : Nonempty (sp70) := by
  have h3503 : Nonempty (CofiniteTopology ℕ) := condition594
  let : Nonempty (CofiniteTopology ℕ) := h3503
  have h3504 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition595
  let : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := h3504
  have h3502 : Nonempty (sp70) := inferInstance
  exact h3502
private theorem fact1653 : ¬(T1Space (sp52)) :=
  have _h3505 : Nonempty (sp70) := condition1652
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp70)))
private theorem fact1654 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h3508 : Nonempty (sp70) := condition1652
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp70)))
private theorem fact1655 : ¬(T2Space (sp52)) :=
  have _h3511 : Nonempty (sp70) := condition1652
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp70)))
private theorem fact1656 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic31 _ _ fact596 («conditional_rule.closed-extension-d-space» (X := (sp70)))
private theorem fact1657 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic31 _ _ fact598 («conditional_rule.closed-extension-well-filtered» (X := (sp70)))
private theorem fact1658 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic31 _ _ fact600 («conditional_rule.closed-extension-sober» (X := (sp70)))
private theorem fact1659 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic28 _ _ fact638 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp70)))
private theorem fact1660 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic36 _ _ _ fact603 («conditional_rule.closed-extension-scott» (X := (sp70)))
private theorem fact1661 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic31 _ _ fact605 («conditional_rule.closed-extension-b-space» (X := (sp70)))
private theorem fact1662 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic31 _ _ fact607 («conditional_rule.closed-extension-c-space» (X := (sp70)))
private theorem fact1663 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic33 _ _ fact609 («conditional_rule.closed-extension-core-compact» (X := (sp70)))
private theorem fact1664 : CompactSpace (sp52) :=
  propLogic33 _ _ fact611 («conditional_rule.closed-extension-compact» (X := (sp70)))
private theorem fact1665 : LocallyCompactSpace (sp52) :=
  propLogic33 _ _ fact613 («conditional_rule.closed-extension-locally-compact» (X := (sp70)))
private theorem fact1666 : PrespectralSpace (sp52) :=
  propLogic33 _ _ fact615 («conditional_rule.closed-extension-compact-open-basis» (X := (sp70)))
private theorem fact1667 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic33 _ _ fact618 («conditional_rule.closed-extension-coherent» (X := (sp70)))
private theorem fact1668 : TopologicalSpace.NoetherianSpace (sp52) :=
  propLogic33 _ _ fact617 («conditional_rule.closed-extension-noetherian» (X := (sp70)))
private theorem fact1669 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h3540 : Nonempty (sp70) := condition1652
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact1670 : ¬(Finite (sp52)) :=
  propLogic31 _ _ fact640 («conditional_rule.closed-extension-finite» (X := (sp70)))
private theorem fact1671 : ¬(Countable (sp52)) :=
  propLogic31 _ _ fact623 («conditional_rule.closed-extension-countable» (X := (sp70)))
private theorem fact1672 : FirstCountableTopology (sp52) :=
  propLogic33 _ _ fact625 («conditional_rule.closed-extension-first-countable» (X := (sp70)))
private theorem fact1673 : ¬(SecondCountableTopology (sp52)) :=
  propLogic31 _ _ fact627 («conditional_rule.closed-extension-second-countable» (X := (sp70)))
private theorem fact1674 : BaireSpace (sp52) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp70)))
private theorem fact1675 : T0Space (sp52) :=
  propLogic33 _ _ fact631 («conditional_rule.closed-extension-t0» (X := (sp70)))
private theorem fact1676 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact171 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1677 : ¬(T1Space (sp61)) :=
  propLogic29 _ _ _ Shared03.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1678 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact367 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1679 : ¬(T2Space (sp61)) :=
  propLogic29 _ _ _ Shared03.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1680 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic34 _ _ _ Shared03.fact1307 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1681 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic34 _ _ _ Shared03.fact1323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1682 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic34 _ _ _ Shared03.fact1324 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1683 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic29 _ _ _ Shared03.fact357 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1684 : TopologyByExample.ScottTopologySpace (sp61) :=
  propLogic53 _ _ _ Shared03.fact368 Shared03.fact1315 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1685 : TopologyByExample.BSpace (sp61) :=
  propLogic53 _ _ _ Shared03.fact123 Shared02.fact454 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1686 : TopologyByExample.CSpace (sp61) :=
  propLogic53 _ _ _ Shared03.fact124 Shared02.fact456 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1687 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic53 _ _ _ Shared03.fact126 Shared02.fact462 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1688 : CompactSpace (sp61) :=
  propLogic53 _ _ _ Shared03.fact113 Shared03.fact1304 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1689 : LocallyCompactSpace (sp61) :=
  propLogic53 _ _ _ Shared03.fact125 Shared02.fact461 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1690 : PrespectralSpace (sp61) :=
  propLogic53 _ _ _ Shared03.fact363 Shared02.fact460 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1691 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic53 _ _ _ Shared03.fact362 Shared03.fact1301 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1692 : TopologicalSpace.NoetherianSpace (sp61) :=
  propLogic53 _ _ _ Shared03.fact112 Shared03.fact1300 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1693 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic29 _ _ _ Shared03.fact372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1694 : ¬(Finite (sp61)) :=
  propLogic29 _ _ _ Shared03.fact364 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1695 : ¬(Countable (sp61)) :=
  propLogic34 _ _ _ Shared03.fact1319 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1696 : FirstCountableTopology (sp61) :=
  propLogic53 _ _ _ Shared03.fact366 Shared03.fact1311 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1697 : ¬(SecondCountableTopology (sp61)) :=
  propLogic34 _ _ _ Shared03.fact1320 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1698 : BaireSpace (sp61) :=
  propLogic53 _ _ _ Shared03.fact361 Shared03.fact1295 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1699 : T0Space (sp61) :=
  propLogic53 _ _ _ Shared03.fact177 Shared03.fact1318 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1700 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic34 _ _ _ Shared01.fact462 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1701 : ¬(T1Space (sp58)) :=
  propLogic29 _ _ _ Shared02.fact473 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1702 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic29 _ _ _ Shared02.fact467 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1703 : ¬(T2Space (sp58)) :=
  propLogic29 _ _ _ Shared02.fact474 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1704 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic29 _ _ _ Shared03.fact1307 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1705 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic29 _ _ _ Shared03.fact1323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1706 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic29 _ _ _ Shared03.fact1324 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1707 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic34 _ _ _ Shared01.fact425 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1708 : TopologyByExample.ScottTopologySpace (sp58) :=
  propLogic53 _ _ _ Shared03.fact1315 Shared01.fact458 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1709 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic34 _ _ _ Shared01.fact430 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1710 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic34 _ _ _ Shared01.fact429 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1711 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic34 _ _ _ Shared01.fact427 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1712 : ¬(CompactSpace (sp58)) :=
  propLogic34 _ _ _ Shared01.fact448 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1713 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic34 _ _ _ Shared01.fact428 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1714 : ¬(PrespectralSpace (sp58)) :=
  propLogic34 _ _ _ Shared01.fact439 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1715 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic53 _ _ _ Shared03.fact1301 Shared01.fact436 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1716 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic34 _ _ _ Shared01.fact456 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1717 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic29 _ _ _ Shared02.fact476 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1718 : ¬(Finite (sp58)) :=
  propLogic29 _ _ _ Shared02.fact465 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1719 : ¬(Countable (sp58)) :=
  propLogic29 _ _ _ Shared03.fact1319 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1720 : FirstCountableTopology (sp58) :=
  propLogic53 _ _ _ Shared03.fact1311 Shared01.fact451 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1721 : ¬(SecondCountableTopology (sp58)) :=
  propLogic29 _ _ _ Shared03.fact1320 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1722 : ¬(BaireSpace (sp58)) :=
  propLogic34 _ _ _ Shared01.fact432 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1723 : T0Space (sp58) :=
  propLogic53 _ _ _ Shared03.fact1318 Shared01.fact418 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1724 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic29 _ _ _ fact1700 («conditional_rule.sum-t-d» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1725 : ¬(T1Space (sp35)) :=
  propLogic34 _ _ _ Shared03.fact598 («conditional_rule.sum-t1» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1726 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic34 _ _ _ Shared03.fact590 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1727 : ¬(T2Space (sp35)) :=
  propLogic34 _ _ _ Shared03.fact599 («conditional_rule.sum-t2» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1728 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic29 _ _ _ fact1704 («conditional_rule.sum-d-space» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1729 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic29 _ _ _ fact1705 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1730 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic29 _ _ _ fact1706 («conditional_rule.sum-sober» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1731 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic29 _ _ _ fact1707 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1732 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic53 _ _ _ fact1708 Shared03.fact594 («conditional_rule.sum-scott» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1733 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic29 _ _ _ fact1709 («conditional_rule.sum-b-space» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1734 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic29 _ _ _ fact1710 («conditional_rule.sum-c-space» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1735 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic29 _ _ _ fact1711 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1736 : ¬(CompactSpace (sp35)) :=
  propLogic29 _ _ _ fact1712 («conditional_rule.sum-compact» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1737 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic29 _ _ _ fact1713 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1738 : ¬(PrespectralSpace (sp35)) :=
  propLogic29 _ _ _ fact1714 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1739 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic34 _ _ _ Shared03.fact105 («conditional_rule.sum-coherent» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1740 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic34 _ _ _ Shared03.fact158 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1741 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic34 _ _ _ Shared03.fact601 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1742 : ¬(Finite (sp35)) :=
  propLogic34 _ _ _ Shared03.fact587 («conditional_rule.sum-finite» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1743 : ¬(Countable (sp35)) :=
  propLogic29 _ _ _ fact1719 («conditional_rule.sum-countable» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1744 : FirstCountableTopology (sp35) :=
  propLogic53 _ _ _ fact1720 Shared03.fact588 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1745 : ¬(SecondCountableTopology (sp35)) :=
  propLogic29 _ _ _ fact1721 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1746 : ¬(BaireSpace (sp35)) :=
  propLogic29 _ _ _ fact1722 («conditional_rule.sum-baire» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1747 : T0Space (sp35) :=
  propLogic53 _ _ _ fact1723 Shared03.fact176 («conditional_rule.sum-t0» (X := (sp58)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1748 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact87 («conditional_rule.sum-t-d» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1749 : ¬(T1Space (sp0)) :=
  propLogic34 _ _ _ Shared00.fact88 («conditional_rule.sum-t1» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1750 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact90 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1751 : ¬(T2Space (sp0)) :=
  propLogic34 _ _ _ Shared00.fact101 («conditional_rule.sum-t2» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1752 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic29 _ _ _ Shared01.fact1387 («conditional_rule.sum-d-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1753 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic29 _ _ _ Shared01.fact1399 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1754 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic29 _ _ _ Shared01.fact1395 («conditional_rule.sum-sober» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1755 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic34 _ _ _ Shared00.fact39 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1756 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic53 _ _ _ Shared01.fact1391 Shared00.fact94 («conditional_rule.sum-scott» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1757 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact48 («conditional_rule.sum-b-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1758 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact51 («conditional_rule.sum-c-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1759 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact64 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1760 : CompactSpace (sp0) :=
  propLogic53 _ _ _ Shared01.fact1385 Shared00.fact57 («conditional_rule.sum-compact» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1761 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact92 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1762 : ¬(PrespectralSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact60 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1763 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic29 _ _ _ Shared01.fact1383 («conditional_rule.sum-coherent» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1764 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact82 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1765 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact104 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1766 : ¬(Finite (sp0)) :=
  propLogic34 _ _ _ Shared00.fact76 («conditional_rule.sum-finite» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1767 : ¬(Countable (sp0)) :=
  propLogic34 _ _ _ Shared00.fact66 («conditional_rule.sum-countable» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1768 : FirstCountableTopology (sp0) :=
  propLogic53 _ _ _ Shared01.fact1389 Shared00.fact79 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1769 : ¬(SecondCountableTopology (sp0)) :=
  propLogic29 _ _ _ Shared01.fact1393 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1770 : BaireSpace (sp0) :=
  propLogic53 _ _ _ Shared01.fact1381 Shared00.fact49 («conditional_rule.sum-baire» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1771 : T0Space (sp0) :=
  propLogic53 _ _ _ Shared01.fact1397 Shared00.fact100 («conditional_rule.sum-t0» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1772 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact87 («conditional_rule.sum-t-d» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1773 : ¬(T1Space (sp1)) :=
  propLogic34 _ _ _ Shared00.fact88 («conditional_rule.sum-t1» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1774 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact90 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1775 : ¬(T2Space (sp1)) :=
  propLogic34 _ _ _ Shared00.fact101 («conditional_rule.sum-t2» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1776 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic29 _ _ _ Shared03.fact1309 («conditional_rule.sum-d-space» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1777 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic29 _ _ _ Shared03.fact1330 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1778 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic29 _ _ _ Shared03.fact1326 («conditional_rule.sum-sober» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1779 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic34 _ _ _ Shared00.fact39 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1780 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic53 _ _ _ Shared03.fact1317 Shared00.fact94 («conditional_rule.sum-scott» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1781 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact48 («conditional_rule.sum-b-space» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1782 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact51 («conditional_rule.sum-c-space» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1783 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact64 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1784 : CompactSpace (sp1) :=
  propLogic53 _ _ _ Shared03.fact1306 Shared00.fact57 («conditional_rule.sum-compact» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1785 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact92 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1786 : ¬(PrespectralSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact60 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1787 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic53 _ _ _ Shared03.fact1303 Shared00.fact55 («conditional_rule.sum-coherent» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1788 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact82 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1789 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact104 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1790 : ¬(Finite (sp1)) :=
  propLogic34 _ _ _ Shared00.fact76 («conditional_rule.sum-finite» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1791 : ¬(Countable (sp1)) :=
  propLogic34 _ _ _ Shared00.fact66 («conditional_rule.sum-countable» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1792 : FirstCountableTopology (sp1) :=
  propLogic53 _ _ _ Shared03.fact1313 Shared00.fact79 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1793 : ¬(SecondCountableTopology (sp1)) :=
  propLogic29 _ _ _ Shared03.fact1322 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1794 : BaireSpace (sp1) :=
  propLogic53 _ _ _ Shared03.fact1297 Shared00.fact49 («conditional_rule.sum-baire» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1795 : T0Space (sp1) :=
  propLogic53 _ _ _ Shared03.fact1328 Shared00.fact100 («conditional_rule.sum-t0» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (sp56))) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
-- 00000000001101000000000: sum(real-scott, sum(poset-two-zeros, product(closed-ray-omega-one, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact12, fact13, fact16, fact20, fact21, fact24, fact25, fact27, fact28, fact29, fact30, fact31, fact34, fact37, fact38⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (11264 : Nat).testBit i.val) :=
  Core.mk_realises 11264 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact12) (dec_false fact13) (dec_true fact16) (dec_true fact20) (dec_false fact21) (dec_true fact24) (dec_false fact25) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact34) (dec_false fact37) (dec_false fact38)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (11264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact41, realises33⟩
-- 00000000101101000000000: sum(real-scott, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact44, fact46, fact48, fact50, fact51, fact52, fact53, fact55, fact59, fact60, fact61, fact63, fact64, fact66, fact67, fact69, fact71, fact73, fact75, fact77, fact79, fact81, fact82⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (11520 : Nat).testBit i.val) :=
  Core.mk_realises 11520 (dec_false fact44) (dec_false fact46) (dec_false fact48) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact55) (dec_true fact59) (dec_false fact60) (dec_true fact61) (dec_true fact63) (dec_false fact64) (dec_true fact66) (dec_false fact67) (dec_false fact69) (dec_false fact71) (dec_false fact73) (dec_false fact75) (dec_false fact77) (dec_false fact79) (dec_false fact81) (dec_false fact82)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (11520 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact84, realises34⟩
-- 00000000001111000000000: open-extension(sum(real-scott, sum(poset-two-zeros, product(closed-ray-omega-one, omega-one-succ-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) := ⟨fact85, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) = (fun i ↦ (15360 : Nat).testBit i.val) :=
  Core.mk_realises 15360 (dec_false fact85) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_true fact97) (dec_true fact98) (dec_true fact99) (dec_true fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))), inferInstance, fact110, realises41⟩
-- 00000000101111000000000: open-extension(sum(real-scott, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact111, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (15616 : Nat).testBit i.val) :=
  Core.mk_realises 15616 (dec_false fact111) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_true fact120) (dec_false fact121) (dec_true fact122) (dec_true fact123) (dec_true fact124) (dec_true fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact135, realises42⟩
-- 00000000000101100000000: sum(product(omega-one, cantor-two-origins), product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (26624 : Nat).testBit i.val) :=
  Core.mk_realises 26624 (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_true fact147) (dec_false fact148) (dec_true fact149) (dec_true fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26624 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact159, realises43⟩
-- 00001000000101100000000: sum(product(cofinite-naturals, spec-reals), product(omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (26640 : Nat).testBit i.val) :=
  Core.mk_realises 26640 (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_true fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_true fact171) (dec_false fact172) (dec_true fact173) (dec_true fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26640 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact183, realises45⟩
-- 00000000011101100000000: sum(discrete-reals, sum(product(poset-two-zeros, omega-one-succ-scott), product(closed-ray-omega-one, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact185, fact187, fact189, fact191, fact193, fact195, fact197, fact199, fact201, fact204, fact206, fact208, fact209, fact211, fact215, fact217, fact218, fact220, fact221, fact222, fact224, fact225, fact227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (28160 : Nat).testBit i.val) :=
  Core.mk_realises 28160 (dec_false fact185) (dec_false fact187) (dec_false fact189) (dec_false fact191) (dec_false fact193) (dec_false fact195) (dec_false fact197) (dec_false fact199) (dec_false fact201) (dec_true fact204) (dec_true fact206) (dec_true fact208) (dec_false fact209) (dec_true fact211) (dec_true fact215) (dec_false fact217) (dec_false fact218) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact224) (dec_false fact225) (dec_false fact227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (28160 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact229, realises49⟩
-- 00000000111101100000000: sum(discrete-reals, sum(nat-upper-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact231, fact233, fact235, fact237, fact239, fact241, fact243, fact245, fact247, fact249, fact251, fact253, fact254, fact256, fact258, fact260, fact261, fact263, fact264, fact265, fact267, fact268, fact270⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (28416 : Nat).testBit i.val) :=
  Core.mk_realises 28416 (dec_false fact231) (dec_false fact233) (dec_false fact235) (dec_false fact237) (dec_false fact239) (dec_false fact241) (dec_false fact243) (dec_false fact245) (dec_true fact247) (dec_true fact249) (dec_true fact251) (dec_true fact253) (dec_false fact254) (dec_true fact256) (dec_true fact258) (dec_false fact260) (dec_false fact261) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact267) (dec_false fact268) (dec_false fact270)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (28416 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact272, realises50⟩
-- 00000000011111100000000: sum(product(poset-two-zeros, omega-one-succ-scott), product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact184, fact186, fact188, fact190, fact192, fact194, fact196, fact198, fact200, fact203, fact205, fact207, fact274, fact210, fact214, fact216, fact275, fact219, fact276, fact277, fact223, fact278, fact226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (32256 : Nat).testBit i.val) :=
  Core.mk_realises 32256 (dec_false fact184) (dec_false fact186) (dec_false fact188) (dec_false fact190) (dec_false fact192) (dec_false fact194) (dec_false fact196) (dec_false fact198) (dec_false fact200) (dec_true fact203) (dec_true fact205) (dec_true fact207) (dec_true fact274) (dec_true fact210) (dec_true fact214) (dec_false fact216) (dec_false fact275) (dec_false fact219) (dec_false fact276) (dec_false fact277) (dec_false fact223) (dec_false fact278) (dec_false fact226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32256 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact228, realises57⟩
-- 00000000111111100000000: sum(nat-upper-alexandrov, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact230, fact232, fact234, fact236, fact238, fact240, fact242, fact244, fact246, fact248, fact250, fact252, fact279, fact255, fact257, fact259, fact280, fact262, fact281, fact282, fact266, fact283, fact269⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (32512 : Nat).testBit i.val) :=
  Core.mk_realises 32512 (dec_false fact230) (dec_false fact232) (dec_false fact234) (dec_false fact236) (dec_false fact238) (dec_false fact240) (dec_false fact242) (dec_false fact244) (dec_true fact246) (dec_true fact248) (dec_true fact250) (dec_true fact252) (dec_true fact279) (dec_true fact255) (dec_true fact257) (dec_false fact259) (dec_false fact280) (dec_false fact262) (dec_false fact281) (dec_false fact282) (dec_false fact266) (dec_false fact283) (dec_false fact269)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact271, realises58⟩
-- 00000000001101010000000: sum(real-scott, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact285, fact287, fact289, fact291, fact293, fact295, fact297, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact309, fact310, fact312, fact314, fact316, fact317, fact318, fact319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (44032 : Nat).testBit i.val) :=
  Core.mk_realises 44032 (dec_false fact285) (dec_false fact287) (dec_false fact289) (dec_false fact291) (dec_false fact293) (dec_false fact295) (dec_false fact297) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_true fact302) (dec_true fact303) (dec_false fact304) (dec_true fact305) (dec_false fact306) (dec_true fact309) (dec_false fact310) (dec_false fact312) (dec_false fact314) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (44032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact320, realises96⟩
-- 00000000101101010000000: sum(real-scott, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (44288 : Nat).testBit i.val) :=
  Core.mk_realises 44288 (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_true fact329) (dec_false fact330) (dec_true fact331) (dec_true fact332) (dec_false fact333) (dec_true fact334) (dec_false fact335) (dec_true fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (44288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact344, realises97⟩
-- 00000000001111010000000: open-extension(sum(real-scott, product(closed-ray-omega-one, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact345, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (48128 : Nat).testBit i.val) :=
  Core.mk_realises 48128 (dec_false fact345) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_true fact356) (dec_true fact357) (dec_true fact358) (dec_true fact359) (dec_false fact360) (dec_true fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (48128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact369, realises104⟩
-- 00000000101111010000000: open-extension(sum(real-scott, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact370, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (48384 : Nat).testBit i.val) :=
  Core.mk_realises 48384 (dec_false fact370) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_true fact379) (dec_false fact380) (dec_true fact381) (dec_true fact382) (dec_true fact383) (dec_true fact384) (dec_false fact385) (dec_true fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (48384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact394, realises105⟩
-- 00000000000101110000000: sum(omega-one, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (59392 : Nat).testBit i.val) :=
  Core.mk_realises 59392 (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_true fact406) (dec_false fact407) (dec_true fact408) (dec_true fact409) (dec_true fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact418, realises106⟩
-- 00001000000101110000000: sum(omega-one, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (59408 : Nat).testBit i.val) :=
  Core.mk_realises 59408 (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_true fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_true fact430) (dec_false fact431) (dec_true fact432) (dec_true fact433) (dec_true fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact442, realises108⟩
-- 00000000011101110000000: sum(discrete-reals, sum(nat-upper-alexandrov, product(closed-ray-omega-one, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact444, fact446, fact448, fact450, fact452, fact454, fact456, fact458, fact460, fact463, fact465, fact467, fact468, fact470, fact473, fact475, fact476, fact478, fact479, fact480, fact482, fact483, fact485⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (60928 : Nat).testBit i.val) :=
  Core.mk_realises 60928 (dec_false fact444) (dec_false fact446) (dec_false fact448) (dec_false fact450) (dec_false fact452) (dec_false fact454) (dec_false fact456) (dec_false fact458) (dec_false fact460) (dec_true fact463) (dec_true fact465) (dec_true fact467) (dec_false fact468) (dec_true fact470) (dec_true fact473) (dec_true fact475) (dec_false fact476) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact482) (dec_false fact483) (dec_false fact485)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (60928 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact487, realises112⟩
-- 00000000111101110000000: sum(discrete-reals, sum(nat-upper-alexandrov, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact489, fact491, fact493, fact495, fact497, fact499, fact501, fact503, fact505, fact507, fact509, fact511, fact512, fact514, fact516, fact518, fact519, fact521, fact522, fact523, fact525, fact526, fact528⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (61184 : Nat).testBit i.val) :=
  Core.mk_realises 61184 (dec_false fact489) (dec_false fact491) (dec_false fact493) (dec_false fact495) (dec_false fact497) (dec_false fact499) (dec_false fact501) (dec_false fact503) (dec_true fact505) (dec_true fact507) (dec_true fact509) (dec_true fact511) (dec_false fact512) (dec_true fact514) (dec_true fact516) (dec_true fact518) (dec_false fact519) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact525) (dec_false fact526) (dec_false fact528)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (61184 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact530, realises113⟩
-- 00000000011111110000000: sum(either-or, sum(nat-upper-alexandrov, product(closed-ray-omega-one, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (65024 : Nat).testBit i.val) :=
  Core.mk_realises 65024 (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_true fact540) (dec_true fact541) (dec_true fact542) (dec_true fact545) (dec_true fact546) (dec_true fact547) (dec_true fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (65024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact556, realises120⟩
-- 00000000111111110000000: sum(either-or, sum(nat-upper-alexandrov, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (65280 : Nat).testBit i.val) :=
  Core.mk_realises 65280 (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_true fact565) (dec_true fact566) (dec_true fact567) (dec_true fact568) (dec_true fact570) (dec_true fact571) (dec_true fact572) (dec_true fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (65280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact581, realises121⟩
-- 00000000011111111000000: sum(nat-upper-alexandrov, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact443, fact445, fact447, fact449, fact451, fact453, fact455, fact457, fact459, fact462, fact464, fact466, fact544, fact469, fact472, fact474, fact582, fact477, fact583, fact584, fact481, fact585, fact484⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (130560 : Nat).testBit i.val) :=
  Core.mk_realises 130560 (dec_false fact443) (dec_false fact445) (dec_false fact447) (dec_false fact449) (dec_false fact451) (dec_false fact453) (dec_false fact455) (dec_false fact457) (dec_false fact459) (dec_true fact462) (dec_true fact464) (dec_true fact466) (dec_true fact544) (dec_true fact469) (dec_true fact472) (dec_true fact474) (dec_true fact582) (dec_false fact477) (dec_false fact583) (dec_false fact584) (dec_false fact481) (dec_false fact585) (dec_false fact484)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (130560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact486, realises128⟩
-- 00000000111111111000000: sum(nat-upper-alexandrov, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact488, fact490, fact492, fact494, fact496, fact498, fact500, fact502, fact504, fact506, fact508, fact510, fact569, fact513, fact515, fact517, fact586, fact520, fact587, fact588, fact524, fact589, fact527⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (130816 : Nat).testBit i.val) :=
  Core.mk_realises 130816 (dec_false fact488) (dec_false fact490) (dec_false fact492) (dec_false fact494) (dec_false fact496) (dec_false fact498) (dec_false fact500) (dec_false fact502) (dec_true fact504) (dec_true fact506) (dec_true fact508) (dec_true fact510) (dec_true fact569) (dec_true fact513) (dec_true fact515) (dec_true fact517) (dec_true fact586) (dec_false fact520) (dec_false fact587) (dec_false fact588) (dec_false fact524) (dec_false fact589) (dec_false fact527)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (130816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact529, realises129⟩
-- 00000000000111111000100: sum(nat-top-scott, product(cofinite-naturals, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness315 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact590, fact591, fact592, fact593, fact597, fact599, fact601, fact602, fact604, fact606, fact608, fact610, fact612, fact614, fact616, fact619, fact620, fact621, fact622, fact624, fact626, fact628, fact630⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises315 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1177600 : Nat).testBit i.val) :=
  Core.mk_realises 1177600 (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact597) (dec_false fact599) (dec_false fact601) (dec_false fact602) (dec_false fact604) (dec_false fact606) (dec_false fact608) (dec_true fact610) (dec_true fact612) (dec_true fact614) (dec_true fact616) (dec_true fact619) (dec_true fact620) (dec_false fact621) (dec_false fact622) (dec_false fact624) (dec_true fact626) (dec_false fact628) (dec_false fact630)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow315 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact632, realises315⟩
-- 10000000000111111000100: product(cofinite-naturals, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness316 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact634, fact635, fact636, fact637, fact596, fact598, fact600, fact638, fact603, fact605, fact607, fact609, fact611, fact613, fact615, fact618, fact617, fact639, fact640, fact623, fact625, fact627, fact629⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises316 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (1177601 : Nat).testBit i.val) :=
  Core.mk_realises 1177601 (dec_true fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact596) (dec_false fact598) (dec_false fact600) (dec_false fact638) (dec_false fact603) (dec_false fact605) (dec_false fact607) (dec_true fact609) (dec_true fact611) (dec_true fact613) (dec_true fact615) (dec_true fact618) (dec_true fact617) (dec_false fact639) (dec_false fact640) (dec_false fact623) (dec_true fact625) (dec_false fact627) (dec_false fact629)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow316 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177601 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact631, realises316⟩
-- 00000000100111111000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness317 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact658, fact659, fact660, fact661, fact662, fact663, fact664⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises317 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  Core.mk_realises 1177856 (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_true fact649) (dec_false fact650) (dec_false fact651) (dec_true fact652) (dec_true fact653) (dec_true fact654) (dec_true fact655) (dec_true fact656) (dec_true fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_true fact662) (dec_false fact663) (dec_false fact664)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow317 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact665, realises317⟩
-- 00000000111111111000100: sum(nat-top-scott, sum(nat-upper-alexandrov, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness320 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact666, fact667, fact668, fact669, fact671, fact673, fact675, fact676, fact678, fact680, fact682, fact684, fact686, fact688, fact690, fact692, fact694, fact695, fact696, fact698, fact700, fact702, fact704⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises320 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1179392 : Nat).testBit i.val) :=
  Core.mk_realises 1179392 (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact671) (dec_false fact673) (dec_false fact675) (dec_false fact676) (dec_true fact678) (dec_true fact680) (dec_true fact682) (dec_true fact684) (dec_true fact686) (dec_true fact688) (dec_true fact690) (dec_true fact692) (dec_true fact694) (dec_false fact695) (dec_false fact696) (dec_false fact698) (dec_true fact700) (dec_false fact702) (dec_false fact704)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow320 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact706, realises320⟩
-- 10000001111111111000100: sum(nat-upper-alexandrov, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness321 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact707, fact708, fact709, fact710, fact670, fact672, fact674, fact711, fact677, fact679, fact681, fact683, fact685, fact687, fact689, fact691, fact693, fact712, fact713, fact697, fact699, fact701, fact703⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises321 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (1179521 : Nat).testBit i.val) :=
  Core.mk_realises 1179521 (dec_true fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact670) (dec_false fact672) (dec_false fact674) (dec_true fact711) (dec_true fact677) (dec_true fact679) (dec_true fact681) (dec_true fact683) (dec_true fact685) (dec_true fact687) (dec_true fact689) (dec_true fact691) (dec_true fact693) (dec_false fact712) (dec_false fact713) (dec_false fact697) (dec_true fact699) (dec_false fact701) (dec_false fact703)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow321 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179521 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact705, realises321⟩
-- 00000000100000000000001: sum(poset-two-zeros, sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness510 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact715, fact716, fact717, fact718, fact720, fact722, fact724, fact726, fact728, fact730, fact732, fact734, fact736, fact738, fact740, fact741, fact742, fact743, fact744, fact746, fact748, fact750, fact752⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises510 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4194560 : Nat).testBit i.val) :=
  Core.mk_realises 4194560 (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact720) (dec_false fact722) (dec_false fact724) (dec_false fact726) (dec_true fact728) (dec_false fact730) (dec_false fact732) (dec_false fact734) (dec_false fact736) (dec_false fact738) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact746) (dec_false fact748) (dec_false fact750) (dec_true fact752)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow510 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact754, realises510⟩
-- 00000000100010000000001: open-extension(sum(poset-two-zeros, sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness523 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact755, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises523 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4198656 : Nat).testBit i.val) :=
  Core.mk_realises 4198656 (dec_false fact755) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_true fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_true fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_true fact778)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow523 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact779, realises523⟩
-- 11001110000101000000001: product(line-two-origins, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness533 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) := ⟨fact782, fact783, fact786, fact787, fact789, fact791, fact793, fact794, fact795, fact796, fact797, fact799, fact800, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact813, fact815, fact816⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises533 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (4204659 : Nat).testBit i.val) :=
  Core.mk_realises 4204659 (dec_true fact782) (dec_true fact783) (dec_false fact786) (dec_false fact787) (dec_true fact789) (dec_true fact791) (dec_true fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_true fact799) (dec_false fact800) (dec_true fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact813) (dec_false fact815) (dec_true fact816)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow533 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204659 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, fact818, realises533⟩
-- 00000000001101000000001: closed-extension(sum(real-scott, sum(poset-two-zeros, product(closed-ray-omega-one, omega-one-succ-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness536 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises536 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) = (fun i ↦ (4205568 : Nat).testBit i.val) :=
  Core.mk_realises 4205568 (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_true fact829) (dec_true fact830) (dec_false fact831) (dec_true fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_true fact841)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow536 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4205568 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))), inferInstance, fact842, realises536⟩
-- 00000000101101000000001: sum(sum(discrete-reals, unit-interval-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness537 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact843, fact844, fact845, fact846, fact848, fact850, fact852, fact853, fact855, fact856, fact858, fact860, fact861, fact863, fact864, fact866, fact867, fact868, fact869, fact870, fact872, fact873, fact876⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises537 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4205824 : Nat).testBit i.val) :=
  Core.mk_realises 4205824 (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact848) (dec_false fact850) (dec_false fact852) (dec_false fact853) (dec_true fact855) (dec_false fact856) (dec_true fact858) (dec_true fact860) (dec_false fact861) (dec_true fact863) (dec_false fact864) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact872) (dec_false fact873) (dec_true fact876)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow537 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4205824 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact878, realises537⟩
-- 00001110101101000000001: sum(discrete-reals, sum(unit-interval-scott, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness538 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact880, fact882, fact884, fact886, fact888, fact891, fact894, fact896, fact898, fact900, fact902, fact904, fact905, fact907, fact909, fact911, fact912, fact914, fact915, fact916, fact918, fact919, fact921⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises538 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4205936 : Nat).testBit i.val) :=
  Core.mk_realises 4205936 (dec_false fact880) (dec_false fact882) (dec_false fact884) (dec_false fact886) (dec_true fact888) (dec_true fact891) (dec_true fact894) (dec_false fact896) (dec_true fact898) (dec_false fact900) (dec_true fact902) (dec_true fact904) (dec_false fact905) (dec_true fact907) (dec_false fact909) (dec_false fact911) (dec_false fact912) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact918) (dec_false fact919) (dec_true fact921)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow538 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4205936 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact923, realises538⟩
-- 11001110000111000000001: product(telophase, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness546 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (T1Space ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) := ⟨fact924, fact925, fact927, fact928, fact929, fact930, fact931, fact933, fact935, fact938, fact939, fact940, fact942, fact943, fact944, fact945, fact947, fact948, fact950, fact952, fact953, fact954, fact955⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises546 : Core.studyRow ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (4208755 : Nat).testBit i.val) :=
  Core.mk_realises 4208755 (dec_true fact924) (dec_true fact925) (dec_false fact927) (dec_false fact928) (dec_true fact929) (dec_true fact930) (dec_true fact931) (dec_false fact933) (dec_false fact935) (dec_false fact938) (dec_false fact939) (dec_true fact940) (dec_true fact942) (dec_true fact943) (dec_false fact944) (dec_false fact945) (dec_false fact947) (dec_false fact948) (dec_false fact950) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_true fact955)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow546 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208755 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, fact956, realises546⟩
-- 00000000001111000000001: sum(product(poset-two-zeros, unit-interval-scott), product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness549 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact980⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises549 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4209664 : Nat).testBit i.val) :=
  Core.mk_realises 4209664 (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_true fact967) (dec_true fact968) (dec_true fact969) (dec_true fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_true fact980)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow549 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209664 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact981, realises549⟩
-- 00000000101111000000001: sum(unit-interval-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness550 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact983, fact985, fact987, fact989, fact990, fact991, fact992, fact994, fact995, fact996, fact997, fact998, fact1000, fact1001, fact1002, fact1003, fact1005, fact1007, fact1009, fact1011, fact1012, fact1014, fact1015⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises550 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4209920 : Nat).testBit i.val) :=
  Core.mk_realises 4209920 (dec_false fact983) (dec_false fact985) (dec_false fact987) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact994) (dec_true fact995) (dec_false fact996) (dec_true fact997) (dec_true fact998) (dec_true fact1000) (dec_true fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1005) (dec_false fact1007) (dec_false fact1009) (dec_false fact1011) (dec_false fact1012) (dec_false fact1014) (dec_true fact1015)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow550 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209920 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact1016, realises550⟩
-- 00001110101111000000001: sum(unit-interval-scott, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness551 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact879, fact881, fact883, fact885, fact887, fact890, fact893, fact895, fact897, fact899, fact901, fact903, fact1017, fact906, fact908, fact910, fact1018, fact913, fact1019, fact1020, fact917, fact1021, fact920⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises551 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4210032 : Nat).testBit i.val) :=
  Core.mk_realises 4210032 (dec_false fact879) (dec_false fact881) (dec_false fact883) (dec_false fact885) (dec_true fact887) (dec_true fact890) (dec_true fact893) (dec_false fact895) (dec_true fact897) (dec_false fact899) (dec_true fact901) (dec_true fact903) (dec_true fact1017) (dec_true fact906) (dec_false fact908) (dec_false fact910) (dec_false fact1018) (dec_false fact913) (dec_false fact1019) (dec_false fact1020) (dec_false fact917) (dec_false fact1021) (dec_true fact920)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow551 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4210032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact922, realises551⟩
-- 00000000000101100000001: sum(product(omega-one, cantor-two-origins), product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness552 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises552 : Core.studyRow (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4220928 : Nat).testBit i.val) :=
  Core.mk_realises 4220928 (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_true fact1033) (dec_false fact1034) (dec_true fact1035) (dec_true fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_true fact1044)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow552 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1045, realises552⟩
-- 00001110000101100000001: sum(omega-one, product(poset-two-zeros, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness557 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises557 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4221040 : Nat).testBit i.val) :=
  Core.mk_realises 4221040 (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_true fact1050) (dec_true fact1051) (dec_true fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_true fact1057) (dec_false fact1058) (dec_true fact1059) (dec_true fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_true fact1068)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow557 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1069, realises557⟩
-- 00000000011101100000001: sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness562 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises562 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4222464 : Nat).testBit i.val) :=
  Core.mk_realises 4222464 (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_true fact1079) (dec_true fact1080) (dec_true fact1081) (dec_false fact1082) (dec_true fact1083) (dec_true fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_true fact1092)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow562 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4222464 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1093, realises562⟩
-- 00000000111101100000001: sum(discrete-reals, sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness563 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1104, fact1105, fact1106, fact1107, fact1108, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises563 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4222720 : Nat).testBit i.val) :=
  Core.mk_realises 4222720 (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_true fact1102) (dec_true fact1104) (dec_true fact1105) (dec_true fact1106) (dec_false fact1107) (dec_true fact1108) (dec_true fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_true fact1118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow563 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4222720 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact1119, realises563⟩
-- 00001110111101100000001: sum(discrete-reals, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness564 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises564 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4222832 : Nat).testBit i.val) :=
  Core.mk_realises 4222832 (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_true fact1124) (dec_true fact1125) (dec_true fact1126) (dec_false fact1127) (dec_true fact1128) (dec_true fact1129) (dec_true fact1130) (dec_true fact1131) (dec_false fact1132) (dec_true fact1133) (dec_true fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_true fact1142)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow564 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4222832 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1143, realises564⟩
-- 10001110000111100000001: product(poset-two-zeros, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness571 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) := ⟨fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises571 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (4225137 : Nat).testBit i.val) :=
  Core.mk_realises 4225137 (dec_true fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_true fact1148) (dec_true fact1149) (dec_true fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_true fact1155) (dec_true fact1156) (dec_true fact1157) (dec_true fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_true fact1168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow571 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225137 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, fact1169, realises571⟩
-- 00000000011111100000001: sum(poset-two-zeros, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness575 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact11, fact1178, fact15, fact19, fact1179, fact23, fact1180, fact26, fact1181, fact1182, fact1183, fact1184, fact33, fact36, fact1185⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises575 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4226560 : Nat).testBit i.val) :=
  Core.mk_realises 4226560 (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact11) (dec_true fact1178) (dec_true fact15) (dec_true fact19) (dec_true fact1179) (dec_true fact23) (dec_true fact1180) (dec_false fact26) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact33) (dec_false fact36) (dec_true fact1185)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow575 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4226560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact40, realises575⟩
-- 00000000111111100000001: sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness576 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact982, fact984, fact986, fact988, fact847, fact849, fact851, fact993, fact854, fact1103, fact857, fact859, fact999, fact862, fact1109, fact865, fact1004, fact1006, fact1008, fact1010, fact871, fact1013, fact875⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises576 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4226816 : Nat).testBit i.val) :=
  Core.mk_realises 4226816 (dec_false fact982) (dec_false fact984) (dec_false fact986) (dec_false fact988) (dec_false fact847) (dec_false fact849) (dec_false fact851) (dec_false fact993) (dec_true fact854) (dec_true fact1103) (dec_true fact857) (dec_true fact859) (dec_true fact999) (dec_true fact862) (dec_true fact1109) (dec_false fact865) (dec_false fact1004) (dec_false fact1006) (dec_false fact1008) (dec_false fact1010) (dec_false fact871) (dec_false fact1013) (dec_true fact875)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow576 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4226816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact877, realises576⟩
-- 00001110111111100000001: product(poset-two-zeros, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness577 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact43, fact45, fact47, fact49, fact57, fact889, fact892, fact54, fact58, fact202, fact56, fact62, fact273, fact65, fact213, fact68, fact70, fact72, fact74, fact76, fact78, fact80, fact874⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises577 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4226928 : Nat).testBit i.val) :=
  Core.mk_realises 4226928 (dec_false fact43) (dec_false fact45) (dec_false fact47) (dec_false fact49) (dec_true fact57) (dec_true fact889) (dec_true fact892) (dec_false fact54) (dec_true fact58) (dec_true fact202) (dec_true fact56) (dec_true fact62) (dec_true fact273) (dec_true fact65) (dec_true fact213) (dec_false fact68) (dec_false fact70) (dec_false fact72) (dec_false fact74) (dec_false fact76) (dec_false fact78) (dec_false fact80) (dec_true fact874)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow577 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4226928 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact83, realises577⟩
-- 00000000100000010000001: sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness592 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact714, fact1186, fact1187, fact1188, fact719, fact721, fact723, fact725, fact727, fact729, fact731, fact733, fact735, fact737, fact739, fact1189, fact1190, fact1191, fact1192, fact745, fact747, fact749, fact751⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises592 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227328 : Nat).testBit i.val) :=
  Core.mk_realises 4227328 (dec_false fact714) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact719) (dec_false fact721) (dec_false fact723) (dec_false fact725) (dec_true fact727) (dec_false fact729) (dec_false fact731) (dec_false fact733) (dec_false fact735) (dec_false fact737) (dec_false fact739) (dec_true fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact745) (dec_false fact747) (dec_false fact749) (dec_true fact751)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow592 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact753, realises592⟩
-- 00000000100010010000001: open-extension(sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness606 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1193, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises606 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231424 : Nat).testBit i.val) :=
  Core.mk_realises 4231424 (dec_false fact1193) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_true fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_true fact1206) (dec_false fact1207) (dec_false fact1208) (dec_true fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow606 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1217, realises606⟩
-- 00000000001101010000001: closed-extension(sum(real-scott, product(closed-ray-omega-one, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness619 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises619 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4238336 : Nat).testBit i.val) :=
  Core.mk_realises 4238336 (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_true fact1228) (dec_true fact1229) (dec_false fact1230) (dec_true fact1231) (dec_false fact1232) (dec_true fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_true fact1240)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow619 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4238336 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact1241, realises619⟩
-- 00000000101101010000001: sum(sum(discrete-reals, unit-interval-scott), sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness620 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1242, fact1243, fact1244, fact1245, fact1247, fact1249, fact1251, fact1252, fact1254, fact1255, fact1257, fact1259, fact1260, fact1262, fact1263, fact1265, fact1266, fact1267, fact1268, fact1269, fact1271, fact1272, fact1274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises620 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4238592 : Nat).testBit i.val) :=
  Core.mk_realises 4238592 (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1247) (dec_false fact1249) (dec_false fact1251) (dec_false fact1252) (dec_true fact1254) (dec_false fact1255) (dec_true fact1257) (dec_true fact1259) (dec_false fact1260) (dec_true fact1262) (dec_false fact1263) (dec_true fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1271) (dec_false fact1272) (dec_true fact1274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow620 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4238592 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1276, realises620⟩
-- 00001110101101010000001: sum(discrete-reals, sum(unit-interval-scott, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness621 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1278, fact1280, fact1282, fact1284, fact1286, fact1288, fact1290, fact1292, fact1294, fact1296, fact1298, fact1300, fact1301, fact1303, fact1305, fact1307, fact1308, fact1310, fact1311, fact1312, fact1314, fact1315, fact1317⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises621 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4238704 : Nat).testBit i.val) :=
  Core.mk_realises 4238704 (dec_false fact1278) (dec_false fact1280) (dec_false fact1282) (dec_false fact1284) (dec_true fact1286) (dec_true fact1288) (dec_true fact1290) (dec_false fact1292) (dec_true fact1294) (dec_false fact1296) (dec_true fact1298) (dec_true fact1300) (dec_false fact1301) (dec_true fact1303) (dec_false fact1305) (dec_true fact1307) (dec_false fact1308) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1314) (dec_false fact1315) (dec_true fact1317)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow621 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4238704 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1319, realises621⟩
-- 00000000001111010000001: sum(unit-interval-scott, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness632 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises632 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4242432 : Nat).testBit i.val) :=
  Core.mk_realises 4242432 (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_true fact1330) (dec_true fact1331) (dec_true fact1332) (dec_true fact1333) (dec_false fact1334) (dec_true fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_true fact1342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow632 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4242432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1343, realises632⟩
-- 00000000101111010000001: sum(unit-interval-scott, sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness633 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1345, fact1347, fact1349, fact1351, fact1352, fact1353, fact1354, fact1356, fact1357, fact1358, fact1359, fact1360, fact1362, fact1363, fact1364, fact1365, fact1366, fact1368, fact1370, fact1372, fact1373, fact1375, fact1376⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises633 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4242688 : Nat).testBit i.val) :=
  Core.mk_realises 4242688 (dec_false fact1345) (dec_false fact1347) (dec_false fact1349) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1356) (dec_true fact1357) (dec_false fact1358) (dec_true fact1359) (dec_true fact1360) (dec_true fact1362) (dec_true fact1363) (dec_false fact1364) (dec_true fact1365) (dec_false fact1366) (dec_false fact1368) (dec_false fact1370) (dec_false fact1372) (dec_false fact1373) (dec_false fact1375) (dec_true fact1376)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow633 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4242688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1377, realises633⟩
-- 00001110101111010000001: sum(unit-interval-scott, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness634 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact1277, fact1279, fact1281, fact1283, fact1285, fact1287, fact1289, fact1291, fact1293, fact1295, fact1297, fact1299, fact1378, fact1302, fact1304, fact1306, fact1379, fact1309, fact1380, fact1381, fact1313, fact1382, fact1316⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises634 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4242800 : Nat).testBit i.val) :=
  Core.mk_realises 4242800 (dec_false fact1277) (dec_false fact1279) (dec_false fact1281) (dec_false fact1283) (dec_true fact1285) (dec_true fact1287) (dec_true fact1289) (dec_false fact1291) (dec_true fact1293) (dec_false fact1295) (dec_true fact1297) (dec_true fact1299) (dec_true fact1378) (dec_true fact1302) (dec_false fact1304) (dec_true fact1306) (dec_false fact1379) (dec_false fact1309) (dec_false fact1380) (dec_false fact1381) (dec_false fact1313) (dec_false fact1382) (dec_true fact1316)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow634 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4242800 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1318, realises634⟩
-- 00000000000101110000001: sum(omega-one, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness635 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises635 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4253696 : Nat).testBit i.val) :=
  Core.mk_realises 4253696 (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_true fact1394) (dec_false fact1395) (dec_true fact1396) (dec_true fact1397) (dec_true fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_true fact1405)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow635 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1406, realises635⟩
-- 00000000011101110000001: sum(discrete-reals, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness644 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises644 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4255232 : Nat).testBit i.val) :=
  Core.mk_realises 4255232 (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_true fact1416) (dec_true fact1417) (dec_true fact1418) (dec_false fact1419) (dec_true fact1420) (dec_true fact1421) (dec_true fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_true fact1429)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow644 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4255232 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1430, realises644⟩
-- 00000000111101110000001: sum(discrete-reals, sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness645 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1441, fact1442, fact1443, fact1444, fact1445, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises645 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4255488 : Nat).testBit i.val) :=
  Core.mk_realises 4255488 (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_true fact1439) (dec_true fact1441) (dec_true fact1442) (dec_true fact1443) (dec_false fact1444) (dec_true fact1445) (dec_true fact1447) (dec_true fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_true fact1455)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow645 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4255488 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1456, realises645⟩
-- 00001110111101110000001: sum(discrete-reals, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness646 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises646 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4255600 : Nat).testBit i.val) :=
  Core.mk_realises 4255600 (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_true fact1461) (dec_true fact1462) (dec_true fact1463) (dec_false fact1464) (dec_true fact1465) (dec_true fact1466) (dec_true fact1467) (dec_true fact1468) (dec_false fact1469) (dec_true fact1470) (dec_true fact1471) (dec_true fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_true fact1479)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow646 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4255600 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1480, realises646⟩
-- 00000000011111110000001: sum(either-or, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness656 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises656 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4259328 : Nat).testBit i.val) :=
  Core.mk_realises 4259328 (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_true fact1490) (dec_true fact1491) (dec_true fact1492) (dec_true fact1493) (dec_true fact1494) (dec_true fact1495) (dec_true fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_true fact1503)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow656 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4259328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1504, realises656⟩
-- 00000000111111110000001: sum(either-or, sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness657 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises657 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4259584 : Nat).testBit i.val) :=
  Core.mk_realises 4259584 (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_true fact1513) (dec_true fact1514) (dec_true fact1515) (dec_true fact1516) (dec_true fact1517) (dec_true fact1518) (dec_true fact1519) (dec_true fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_true fact1527)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow657 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4259584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1528, realises657⟩
-- 00001110111111110000001: sum(either-or, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness658 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises658 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4259696 : Nat).testBit i.val) :=
  Core.mk_realises 4259696 (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_true fact1533) (dec_true fact1534) (dec_true fact1535) (dec_false fact1536) (dec_true fact1537) (dec_true fact1538) (dec_true fact1539) (dec_true fact1540) (dec_true fact1541) (dec_true fact1542) (dec_true fact1543) (dec_true fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_true fact1551)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow658 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4259696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1552, realises658⟩
-- 00000000011111111000001: product(closed-ray-omega-one, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness667 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact284, fact286, fact288, fact290, fact292, fact294, fact296, fact298, fact10, fact461, fact14, fact18, fact543, fact22, fact471, fact308, fact307, fact311, fact313, fact315, fact32, fact35, fact979⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises667 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4324864 : Nat).testBit i.val) :=
  Core.mk_realises 4324864 (dec_false fact284) (dec_false fact286) (dec_false fact288) (dec_false fact290) (dec_false fact292) (dec_false fact294) (dec_false fact296) (dec_false fact298) (dec_false fact10) (dec_true fact461) (dec_true fact14) (dec_true fact18) (dec_true fact543) (dec_true fact22) (dec_true fact471) (dec_true fact308) (dec_true fact307) (dec_false fact311) (dec_false fact313) (dec_false fact315) (dec_false fact32) (dec_false fact35) (dec_true fact979)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow667 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4324864 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact39, realises667⟩
-- 00000000111111111000001: sum(omega-one-succ-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness668 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1344, fact1346, fact1348, fact1350, fact1246, fact1248, fact1250, fact1355, fact1253, fact1440, fact1256, fact1258, fact1361, fact1261, fact1446, fact1264, fact1553, fact1367, fact1369, fact1371, fact1270, fact1374, fact1273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises668 : Core.studyRow ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4325120 : Nat).testBit i.val) :=
  Core.mk_realises 4325120 (dec_false fact1344) (dec_false fact1346) (dec_false fact1348) (dec_false fact1350) (dec_false fact1246) (dec_false fact1248) (dec_false fact1250) (dec_false fact1355) (dec_true fact1253) (dec_true fact1440) (dec_true fact1256) (dec_true fact1258) (dec_true fact1361) (dec_true fact1261) (dec_true fact1446) (dec_true fact1264) (dec_true fact1553) (dec_false fact1367) (dec_false fact1369) (dec_false fact1371) (dec_false fact1270) (dec_false fact1374) (dec_true fact1273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow668 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4325120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1275, realises668⟩
-- 00001110111111111000001: omega-one-succ-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness669 : (¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(T1Space TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(T2Space TopologyByExample.OmegaOneSuccScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (CompactSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (LocallyCompactSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (PrespectralSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(Finite TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(Countable TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.OmegaOneSuccScottSpace)) ∧ (BaireSpace TopologyByExample.OmegaOneSuccScottSpace) := ⟨Shared03.fact390, Shared03.fact392, Shared03.fact387, Shared03.fact393, Shared03.fact378, Shared03.fact380, Shared03.fact379, Shared03.fact374, Shared03.fact388, Shared03.fact375, Shared03.fact376, fact17, Shared03.fact384, Shared03.fact377, fact212, Shared03.fact383, Shared03.fact382, Shared03.fact395, Shared03.fact386, Shared03.fact385, Shared03.fact373, Shared03.fact389, Shared03.fact381⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises669 : Core.studyRow (TopologyByExample.OmegaOneSuccScottSpace) = (fun i ↦ (4325232 : Nat).testBit i.val) :=
  Core.mk_realises 4325232 (dec_false Shared03.fact390) (dec_false Shared03.fact392) (dec_false Shared03.fact387) (dec_false Shared03.fact393) (dec_true Shared03.fact378) (dec_true Shared03.fact380) (dec_true Shared03.fact379) (dec_false Shared03.fact374) (dec_true Shared03.fact388) (dec_true Shared03.fact375) (dec_true Shared03.fact376) (dec_true fact17) (dec_true Shared03.fact384) (dec_true Shared03.fact377) (dec_true fact212) (dec_true Shared03.fact383) (dec_true Shared03.fact382) (dec_false Shared03.fact395) (dec_false Shared03.fact386) (dec_false Shared03.fact385) (dec_false Shared03.fact373) (dec_false Shared03.fact389) (dec_true Shared03.fact381)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow669 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4325232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OmegaOneSuccScottSpace), inferInstance, Shared03.fact391, realises669⟩
-- 00000000111111100000101: sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness806 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises806 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275392 : Nat).testBit i.val) :=
  Core.mk_realises 5275392 (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_true fact1562) (dec_true fact1563) (dec_true fact1564) (dec_true fact1565) (dec_true fact1566) (dec_true fact1567) (dec_true fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_true fact1574) (dec_false fact1575) (dec_true fact1576)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow806 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1577, realises806⟩
-- 10000001111111100000101: sum(poset-two-zeros, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness808 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises808 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5275521 : Nat).testBit i.val) :=
  Core.mk_realises 5275521 (dec_true fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_true fact1585) (dec_true fact1586) (dec_true fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590) (dec_true fact1591) (dec_true fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_true fact1598) (dec_false fact1599) (dec_true fact1600)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow808 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275521 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1601, realises808⟩
-- 10001110000101110000101: omega-one-closed-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness854 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(T1Space (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(Finite (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(Countable (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (BaireSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) := ⟨fact1602, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises854 : Core.studyRow (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) = (fun i ↦ (5302385 : Nat).testBit i.val) :=
  Core.mk_realises 5302385 (dec_true fact1602) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_true fact1607) (dec_true fact1608) (dec_true fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_true fact1614) (dec_false fact1615) (dec_true fact1616) (dec_true fact1617) (dec_true fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_true fact1623) (dec_false fact1624) (dec_true fact1625)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow854 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension TopologyByExample.OmegaOne), inferInstance, fact1626, realises854⟩
-- 00000000111111110000101: sum(power-nat-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness873 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises873 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5308160 : Nat).testBit i.val) :=
  Core.mk_realises 5308160 (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_true fact1635) (dec_true fact1636) (dec_true fact1637) (dec_true fact1638) (dec_true fact1639) (dec_true fact1640) (dec_true fact1641) (dec_true fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_true fact1647) (dec_false fact1648) (dec_true fact1649)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow873 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1650, realises873⟩
-- 10000000000111111000101: closed-extension(product(cofinite-naturals, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness878 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1651, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises878 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5371905 : Nat).testBit i.val) :=
  Core.mk_realises 5371905 (dec_true fact1651) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_true fact1663) (dec_true fact1664) (dec_true fact1665) (dec_true fact1666) (dec_true fact1667) (dec_true fact1668) (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_true fact1672) (dec_false fact1673) (dec_true fact1674)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow878 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5371905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1675, realises878⟩
-- 00000000100111111000101: sum(two-chains-top-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness879 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨Shared01.fact1370, Shared01.fact1373, Shared01.fact1360, Shared01.fact1375, Shared03.fact1308, Shared03.fact1329, Shared03.fact1325, Shared01.fact1334, Shared03.fact1316, Shared01.fact1335, Shared01.fact1338, Shared01.fact1350, Shared03.fact1305, Shared01.fact1361, Shared01.fact1346, Shared03.fact1302, fact657, Shared01.fact1379, Shared01.fact1356, Shared01.fact1352, Shared03.fact1312, Shared03.fact1321, Shared03.fact1296⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises879 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5372160 : Nat).testBit i.val) :=
  Core.mk_realises 5372160 (dec_false Shared01.fact1370) (dec_false Shared01.fact1373) (dec_false Shared01.fact1360) (dec_false Shared01.fact1375) (dec_false Shared03.fact1308) (dec_false Shared03.fact1329) (dec_false Shared03.fact1325) (dec_false Shared01.fact1334) (dec_true Shared03.fact1316) (dec_false Shared01.fact1335) (dec_false Shared01.fact1338) (dec_true Shared01.fact1350) (dec_true Shared03.fact1305) (dec_true Shared01.fact1361) (dec_true Shared01.fact1346) (dec_true Shared03.fact1302) (dec_true fact657) (dec_false Shared01.fact1379) (dec_false Shared01.fact1356) (dec_false Shared01.fact1352) (dec_true Shared03.fact1312) (dec_false Shared03.fact1321) (dec_true Shared03.fact1296)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow879 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5372160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, Shared03.fact1327, realises879⟩
-- 00000000111111111000101: sum(nat-top-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness882 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises882 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5373696 : Nat).testBit i.val) :=
  Core.mk_realises 5373696 (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_true fact1684) (dec_true fact1685) (dec_true fact1686) (dec_true fact1687) (dec_true fact1688) (dec_true fact1689) (dec_true fact1690) (dec_true fact1691) (dec_true fact1692) (dec_false fact1693) (dec_false fact1694) (dec_false fact1695) (dec_true fact1696) (dec_false fact1697) (dec_true fact1698)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow882 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1699, realises882⟩
-- 10000001111111111000101: omega-one-two-copies-alexandrov
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness883 : (TopologyByExample.TDSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(T1Space TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(T2Space TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (AlexandrovDiscrete TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.BSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (CompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (LocallyCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (PrespectralSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(Finite TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(Countable TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (FirstCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(SecondCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (BaireSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) := ⟨fact633, Shared02.fact473, Shared02.fact467, Shared02.fact474, Shared03.fact1307, Shared03.fact1323, Shared03.fact1324, Shared03.fact1310, Shared03.fact1315, Shared02.fact454, Shared02.fact456, Shared02.fact462, Shared03.fact1304, Shared02.fact461, Shared02.fact460, Shared03.fact1301, Shared03.fact1300, Shared02.fact476, Shared02.fact465, Shared03.fact1319, Shared03.fact1311, Shared03.fact1320, Shared03.fact1295⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises883 : Core.studyRow (TopologyByExample.OmegaOneTwoCopiesAlexSpace) = (fun i ↦ (5373825 : Nat).testBit i.val) :=
  Core.mk_realises 5373825 (dec_true fact633) (dec_false Shared02.fact473) (dec_false Shared02.fact467) (dec_false Shared02.fact474) (dec_false Shared03.fact1307) (dec_false Shared03.fact1323) (dec_false Shared03.fact1324) (dec_true Shared03.fact1310) (dec_true Shared03.fact1315) (dec_true Shared02.fact454) (dec_true Shared02.fact456) (dec_true Shared02.fact462) (dec_true Shared03.fact1304) (dec_true Shared02.fact461) (dec_true Shared02.fact460) (dec_true Shared03.fact1301) (dec_true Shared03.fact1300) (dec_false Shared02.fact476) (dec_false Shared02.fact465) (dec_false Shared03.fact1319) (dec_true Shared03.fact1311) (dec_false Shared03.fact1320) (dec_true Shared03.fact1295)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow883 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OmegaOneTwoCopiesAlexSpace), inferInstance, Shared03.fact1318, realises883⟩
-- 00000000100000010000100: sum(omega-one-two-copies-alexandrov, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1135 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1135 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (1081600 : Nat).testBit i.val) :=
  Core.mk_realises 1081600 (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_true fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_true fact1715) (dec_false fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_true fact1720) (dec_false fact1721) (dec_false fact1722)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1723, realises1135⟩
-- 00000000100000000000100: sum(sum(omega-one-two-copies-alexandrov, smyth-powerdomain-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1154 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1154 : Core.studyRow (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (1048832 : Nat).testBit i.val) :=
  Core.mk_realises 1048832 (dec_false fact1724) (dec_false fact1725) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_true fact1732) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_false fact1738) (dec_false fact1739) (dec_false fact1740) (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_true fact1744) (dec_false fact1745) (dec_false fact1746)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048832 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1747, realises1154⟩
-- 00000000100010000000101: sum(sum(two-chains-top-scott, sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott))), closed-extension(open-extension(smyth-powerdomain-rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1161 : (¬(TopologyByExample.TDSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T1Space (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T2Space (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (CompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(PrespectralSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Finite (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Countable (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (FirstCountableTopology (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (BaireSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769, fact1770⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1161 : Core.studyRow (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) = (fun i ↦ (5247232 : Nat).testBit i.val) :=
  Core.mk_realises 5247232 (dec_false fact1748) (dec_false fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_false fact1754) (dec_false fact1755) (dec_true fact1756) (dec_false fact1757) (dec_false fact1758) (dec_false fact1759) (dec_true fact1760) (dec_false fact1761) (dec_false fact1762) (dec_false fact1763) (dec_false fact1764) (dec_false fact1765) (dec_false fact1766) (dec_false fact1767) (dec_true fact1768) (dec_false fact1769) (dec_true fact1770)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247232 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))), inferInstance, fact1771, realises1161⟩
-- 00000000100010010000101: sum(sum(unit-interval-scott, sum(two-chains-top-scott, omega-one-two-copies-alexandrov)), closed-extension(open-extension(smyth-powerdomain-rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1165 : (¬(TopologyByExample.TDSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T1Space (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T2Space (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (CompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(PrespectralSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Finite (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Countable (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (FirstCountableTopology (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (BaireSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1165 : Core.studyRow (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) = (fun i ↦ (5280000 : Nat).testBit i.val) :=
  Core.mk_realises 5280000 (dec_false fact1772) (dec_false fact1773) (dec_false fact1774) (dec_false fact1775) (dec_false fact1776) (dec_false fact1777) (dec_false fact1778) (dec_false fact1779) (dec_true fact1780) (dec_false fact1781) (dec_false fact1782) (dec_false fact1783) (dec_true fact1784) (dec_false fact1785) (dec_false fact1786) (dec_true fact1787) (dec_false fact1788) (dec_false fact1789) (dec_false fact1790) (dec_false fact1791) (dec_true fact1792) (dec_false fact1793) (dec_true fact1794)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5280000 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))), inferInstance, fact1795, realises1165⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
