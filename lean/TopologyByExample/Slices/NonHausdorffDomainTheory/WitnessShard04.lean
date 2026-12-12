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
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.GillmanJerisonLambda
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.Helly
import TopologyByExample.Spaces.LambdaConnectedness
import TopologyByExample.Spaces.LambdaCovering
import TopologyByExample.Spaces.LambdaLargeSubspace
public import TopologyByExample.Spaces.LambdaMetacompactness
import TopologyByExample.Spaces.LambdaPaths
public import TopologyByExample.Spaces.LambdaProfile
public import TopologyByExample.Spaces.LambdaPseudocompact
public import TopologyByExample.Spaces.LambdaRemainder
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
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
import TopologyByExample.Theorems.CoordinateCardinalities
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
Generated witness proof shard 04 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp5 := TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp10 := TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp12 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp14 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp15 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp16 := ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp24 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp26 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp29 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp32 := (TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp34 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp36 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp37 := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)
private noncomputable abbrev sp38 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp39 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp40 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp41 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp42 := (ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp43 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp44 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp45 := (TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp46 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp48 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp49 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp50 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp51 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp52 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp53 := TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp54 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp55 := TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp56 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp57 := (TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp58 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp59 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp61 := (TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp62 := (TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp63 := (TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp64 := TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)
private noncomputable abbrev sp65 := (TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp66 := (ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp67 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp68 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp69 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp70 := TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp71 := TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp72 := TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)
private noncomputable abbrev sp73 := (TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic28 _ _ _ Shared01.fact1003 («conditional_rule.sum-t-d» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact1 : ¬(T1Space (sp24)) :=
  propLogic28 _ _ _ Shared01.fact1007 («conditional_rule.sum-t1» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic28 _ _ _ Shared01.fact1000 («conditional_rule.sum-kc-space» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact3 : ¬(T2Space (sp24)) :=
  propLogic26 _ _ _ Shared00.fact558 («conditional_rule.sum-t2» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact4 : TopologyByExample.DSpace (sp24) :=
  propLogic30 _ _ _ Shared01.fact596 Shared01.fact997 («conditional_rule.sum-d-space» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic30 _ _ _ Shared01.fact591 Shared01.fact1011 («conditional_rule.sum-well-filtered» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic26 _ _ _ Shared01.fact607 («conditional_rule.sum-sober» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic26 _ _ _ Shared00.fact523 («conditional_rule.sum-alexandrov» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic26 _ _ _ Shared00.fact554 («conditional_rule.sum-scott» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic26 _ _ _ Shared00.fact527 («conditional_rule.sum-b-space» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic26 _ _ _ Shared00.fact526 («conditional_rule.sum-c-space» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic26 _ _ _ Shared01.fact593 («conditional_rule.sum-core-compact» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact12 : ¬(CompactSpace (sp24)) :=
  propLogic26 _ _ _ Shared01.fact577 («conditional_rule.sum-compact» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic26 _ _ _ Shared01.fact592 («conditional_rule.sum-locally-compact» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp24)) :=
  propLogic26 _ _ _ Shared00.fact540 («conditional_rule.sum-compact-open-basis» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic28 _ _ _ Shared01.fact992 («conditional_rule.sum-coherent» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic26 _ _ _ Shared00.fact552 («conditional_rule.sum-noetherian» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic26 _ _ _ Shared00.fact560 («conditional_rule.sum-zero-dimensional» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact18 : ¬(Finite (sp24)) :=
  propLogic26 _ _ _ Shared00.fact548 («conditional_rule.sum-finite» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact19 : ¬(Countable (sp24)) :=
  propLogic28 _ _ _ Shared01.fact993 («conditional_rule.sum-countable» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp24)) :=
  propLogic26 _ _ _ Shared01.fact600 («conditional_rule.sum-first-countable» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp24)) :=
  propLogic26 _ _ _ Shared01.fact605 («conditional_rule.sum-second-countable» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact22 : ¬(BaireSpace (sp24)) :=
  propLogic26 _ _ _ Shared01.fact582 («conditional_rule.sum-baire» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact23 : T0Space (sp24) :=
  propLogic30 _ _ _ Shared01.fact611 Shared01.fact1005 («conditional_rule.sum-t0» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp54) :=
  propLogic72 _ _ _ Shared03.fact1028 Shared01.fact609 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact25 : T1Space (sp54) :=
  propLogic72 _ _ _ Shared03.fact1017 Shared01.fact572 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic27 _ _ _ Shared00.fact1553 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact27 : ¬(T2Space (sp54)) :=
  propLogic31 _ _ _ Shared00.fact558 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact28 : TopologyByExample.DSpace (sp54) :=
  propLogic72 _ _ _ Shared03.fact1018 Shared01.fact596 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact29 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic72 _ _ _ Shared03.fact1064 Shared01.fact591 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic31 _ _ _ Shared01.fact607 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact31 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic31 _ _ _ Shared00.fact523 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic31 _ _ _ Shared00.fact554 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic31 _ _ _ Shared00.fact527 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic31 _ _ _ Shared00.fact526 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic31 _ _ _ Shared01.fact593 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact36 : ¬(CompactSpace (sp54)) :=
  propLogic31 _ _ _ Shared01.fact577 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact37 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic31 _ _ _ Shared01.fact592 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact38 : ¬(PrespectralSpace (sp54)) :=
  propLogic31 _ _ _ Shared00.fact540 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic27 _ _ _ Shared03.fact1003 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic31 _ _ _ Shared00.fact552 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic31 _ _ _ Shared00.fact560 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact42 : ¬(Finite (sp54)) :=
  propLogic31 _ _ _ Shared00.fact548 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact43 : ¬(Countable (sp54)) :=
  propLogic27 _ _ _ Shared03.fact1015 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact44 : ¬(FirstCountableTopology (sp54)) :=
  propLogic31 _ _ _ Shared01.fact600 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact45 : ¬(SecondCountableTopology (sp54)) :=
  propLogic31 _ _ _ Shared01.fact605 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact46 : ¬(BaireSpace (sp54)) :=
  propLogic31 _ _ _ Shared01.fact582 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact47 : T0Space (sp54) :=
  propLogic72 _ _ _ Shared03.fact1031 Shared01.fact611 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact48 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic18 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition49 : Nonempty TopologyByExample.Telophase := by
  have h102 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition50 : Nonempty TopologyByExample.SpecRealSpace := by
  have h104 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition51 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := by
  have h103 : Nonempty TopologyByExample.Telophase := condition49
  let : Nonempty TopologyByExample.Telophase := h103
  have h105 : Nonempty TopologyByExample.SpecRealSpace := condition50
  let : Nonempty TopologyByExample.SpecRealSpace := h105
  have h101 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := inferInstance
  exact h101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition52 : Nonempty (sp24) := by
  have h106 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := condition51
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := h106
  have h100 : Nonempty (sp24) := inferInstance
  exact h100
private theorem fact53 : ¬(T1Space (sp10)) :=
  have _h107 : Nonempty (sp24) := condition52
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp24)))
private theorem fact54 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h110 : Nonempty (sp24) := condition52
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp24)))
private theorem fact55 : ¬(T2Space (sp10)) :=
  have _h113 : Nonempty (sp24) := condition52
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp24)))
private theorem fact56 : TopologyByExample.DSpace (sp10) :=
  propLogic6 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp24)))
private theorem fact57 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic6 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp24)))
private theorem fact58 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic18 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp24)))
private theorem fact59 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic18 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp24)))
private theorem fact60 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic18 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp24)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic18 _ _ fact9 («conditional_rule.open-extension-b-space» (X := (sp24)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic18 _ _ fact10 («conditional_rule.open-extension-c-space» (X := (sp24)))
private theorem fact63 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic18 _ _ fact11 («conditional_rule.open-extension-core-compact» (X := (sp24)))
private theorem fact64 : CompactSpace (sp10) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp24)))
private theorem fact65 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic18 _ _ fact13 («conditional_rule.open-extension-locally-compact» (X := (sp24)))
private theorem fact66 : ¬(PrespectralSpace (sp10)) :=
  propLogic18 _ _ fact14 («conditional_rule.open-extension-compact-open-basis» (X := (sp24)))
private theorem fact67 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic18 _ _ fact15 («conditional_rule.open-extension-coherent» (X := (sp24)))
private theorem fact68 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic18 _ _ fact16 («conditional_rule.open-extension-noetherian» (X := (sp24)))
private theorem fact69 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h142 : Nonempty (sp24) := condition52
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact70 : ¬(Finite (sp10)) :=
  propLogic18 _ _ fact18 («conditional_rule.open-extension-finite» (X := (sp24)))
private theorem fact71 : ¬(Countable (sp10)) :=
  propLogic18 _ _ fact19 («conditional_rule.open-extension-countable» (X := (sp24)))
private theorem fact72 : ¬(FirstCountableTopology (sp10)) :=
  propLogic18 _ _ fact20 («conditional_rule.open-extension-first-countable» (X := (sp24)))
private theorem fact73 : ¬(SecondCountableTopology (sp10)) :=
  propLogic18 _ _ fact21 («conditional_rule.open-extension-second-countable» (X := (sp24)))
private theorem fact74 : ¬(BaireSpace (sp10)) :=
  propLogic18 _ _ fact22 («conditional_rule.open-extension-baire» (X := (sp24)))
private theorem fact75 : T0Space (sp10) :=
  propLogic6 _ _ fact23 («conditional_rule.open-extension-t0» (X := (sp24)))
private theorem fact76 : TopologyByExample.TDSpace (sp31) :=
  propLogic6 _ _ fact24 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition77 : Nonempty (sp54) := by
  have h160 : Nonempty TopologyByExample.Telophase := condition49
  let : Nonempty TopologyByExample.Telophase := h160
  have h159 : Nonempty (sp54) := inferInstance
  exact h159
private theorem fact78 : ¬(T1Space (sp31)) :=
  have _h161 : Nonempty (sp54) := condition77
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact79 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h164 : Nonempty (sp54) := condition77
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact80 : ¬(T2Space (sp31)) :=
  have _h167 : Nonempty (sp54) := condition77
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact81 : TopologyByExample.DSpace (sp31) :=
  propLogic6 _ _ fact28 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact82 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic6 _ _ fact29 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact83 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic18 _ _ fact30 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact84 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic18 _ _ fact31 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact85 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic18 _ _ fact32 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact86 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic18 _ _ fact33 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact87 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic18 _ _ fact34 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact88 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic18 _ _ fact35 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact89 : CompactSpace (sp31) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact90 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic18 _ _ fact37 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact91 : ¬(PrespectralSpace (sp31)) :=
  propLogic18 _ _ fact38 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact92 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic18 _ _ fact39 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact93 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic18 _ _ fact40 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact94 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h196 : Nonempty (sp54) := condition77
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact95 : ¬(Finite (sp31)) :=
  propLogic18 _ _ fact42 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact96 : ¬(Countable (sp31)) :=
  propLogic18 _ _ fact43 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact97 : ¬(FirstCountableTopology (sp31)) :=
  propLogic18 _ _ fact44 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact98 : ¬(SecondCountableTopology (sp31)) :=
  propLogic18 _ _ fact45 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact99 : ¬(BaireSpace (sp31)) :=
  propLogic18 _ _ fact46 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact100 : T0Space (sp31) :=
  propLogic6 _ _ fact47 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact101 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic27 _ _ _ Shared03.fact809 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact102 : ¬(T1Space (sp51)) :=
  propLogic27 _ _ _ Shared03.fact813 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact103 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic27 _ _ _ Shared01.fact999 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact104 : ¬(T2Space (sp51)) :=
  propLogic31 _ _ _ Shared00.fact558 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact105 : TopologyByExample.DSpace (sp51) :=
  propLogic72 _ _ _ Shared03.fact795 Shared01.fact596 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact106 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic72 _ _ _ Shared03.fact775 Shared01.fact591 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact107 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic31 _ _ _ Shared01.fact607 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact108 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic31 _ _ _ Shared00.fact523 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact109 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic31 _ _ _ Shared00.fact554 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact110 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic31 _ _ _ Shared00.fact527 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact111 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic31 _ _ _ Shared00.fact526 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact112 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic31 _ _ _ Shared01.fact593 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact113 : ¬(CompactSpace (sp51)) :=
  propLogic31 _ _ _ Shared01.fact577 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact114 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic31 _ _ _ Shared01.fact592 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact115 : ¬(PrespectralSpace (sp51)) :=
  propLogic31 _ _ _ Shared00.fact540 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact116 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic72 _ _ _ Shared00.fact1133 Shared00.fact539 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact117 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic31 _ _ _ Shared00.fact552 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact118 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic31 _ _ _ Shared00.fact560 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact119 : ¬(Finite (sp51)) :=
  propLogic31 _ _ _ Shared00.fact548 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact120 : ¬(Countable (sp51)) :=
  propLogic27 _ _ _ Shared03.fact1400 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact121 : ¬(FirstCountableTopology (sp51)) :=
  propLogic31 _ _ _ Shared01.fact600 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact122 : ¬(SecondCountableTopology (sp51)) :=
  propLogic31 _ _ _ Shared01.fact605 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact123 : ¬(BaireSpace (sp51)) :=
  propLogic31 _ _ _ Shared01.fact582 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact124 : T0Space (sp51) :=
  propLogic72 _ _ _ Shared03.fact794 Shared01.fact611 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact125 : TopologyByExample.TDSpace (sp38) :=
  propLogic73 _ _ _ Shared02.fact167 Shared01.fact610 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact126 : ¬(T1Space (sp38)) :=
  propLogic16 _ _ _ Shared01.fact613 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact127 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp55)) :=
  propLogic1 _ _ Shared01.fact613 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp55)))
private theorem fact128 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp55)))
private theorem fact129 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic16 _ _ _ fact128 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact130 : CompactSpace (sp55) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp72)))
private theorem fact131 : ¬(TopologyByExample.ScatteredSpace (sp72)) :=
  propLogic25 _ _ _ Shared01.fact572 Shared01.fact607 (fun _ _ ↦ «conditional_rule.t1-scattered-implies-sober» (X := (sp72)))
private theorem fact132 : ¬(TopologyByExample.ScatteredSpace (sp55)) :=
  propLogic11 _ _ fact131 («conditional_rule.open-extension-scattered» (X := (sp72)))
private theorem fact133 : ¬(T2Space (sp55)) :=
  propLogic67 _ _ _ _ fact130 Shared01.fact595 fact132 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (sp55)))
private theorem fact134 : ¬(T2Space (sp38)) :=
  propLogic16 _ _ _ fact133 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact135 : TopologyByExample.DSpace (sp38) :=
  propLogic73 _ _ _ Shared02.fact131 Shared01.fact597 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact136 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic73 _ _ _ Shared02.fact639 Shared01.fact614 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact137 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic16 _ _ _ Shared01.fact608 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact138 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic11 _ _ Shared00.fact523 («conditional_rule.open-extension-alexandrov» (X := (sp72)))
private theorem fact139 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic16 _ _ _ fact138 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact140 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic11 _ _ Shared00.fact554 («conditional_rule.open-extension-scott» (X := (sp72)))
private theorem fact141 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic16 _ _ _ fact140 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact142 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic11 _ _ Shared00.fact527 («conditional_rule.open-extension-b-space» (X := (sp72)))
private theorem fact143 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic16 _ _ _ fact142 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact144 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic11 _ _ Shared00.fact526 («conditional_rule.open-extension-c-space» (X := (sp72)))
private theorem fact145 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic16 _ _ _ fact144 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact146 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic16 _ _ _ Shared01.fact594 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact147 : ¬(CompactSpace (sp38)) :=
  propLogic21 _ _ _ Shared02.fact105 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact148 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic16 _ _ _ Shared01.fact602 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact149 : ¬(PrespectralSpace (sp55)) :=
  propLogic11 _ _ Shared00.fact540 («conditional_rule.open-extension-compact-open-basis» (X := (sp72)))
private theorem fact150 : ¬(PrespectralSpace (sp38)) :=
  propLogic16 _ _ _ fact149 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact151 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic13 _ _ Shared00.fact539 («conditional_rule.open-extension-coherent» (X := (sp72)))
private theorem fact152 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic73 _ _ _ Shared02.fact630 fact151 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact153 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic11 _ _ Shared00.fact552 («conditional_rule.open-extension-noetherian» (X := (sp72)))
private theorem fact154 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic16 _ _ _ fact153 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact155 : LocallyConnectedSpace (sp72) :=
  propLogic4 _ _ Shared01.fact570 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (sp72)))
private theorem fact156 : LocallyConnectedSpace (sp55) :=
  propLogic13 _ _ fact155 («conditional_rule.open-extension-locally-connected» (X := (sp72)))
private theorem fact157 : TopologyByExample.TotallyPathDisconnectedSpace (sp72) :=
  propLogic51 _ _ _ Shared01.fact571 Shared01.fact572 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (sp72)))
private theorem fact158 : ¬(LocallyPathConnectedSpace (sp72)) :=
  propLogic7 _ _ _ fact157 Shared01.fact580 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (sp72)))
private theorem fact159 : ¬(LocallyPathConnectedSpace (sp55)) :=
  propLogic11 _ _ fact158 («conditional_rule.open-extension-locally-path-connected» (X := (sp72)))
private theorem fact160 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic33 _ _ _ fact156 fact159 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (sp55)))
private theorem fact161 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic16 _ _ _ fact160 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact162 : ¬(Finite (sp55)) :=
  propLogic11 _ _ Shared00.fact548 («conditional_rule.open-extension-finite» (X := (sp72)))
private theorem fact163 : ¬(Finite (sp38)) :=
  propLogic16 _ _ _ fact162 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact164 : ¬(Countable (sp38)) :=
  propLogic21 _ _ _ Shared02.fact127 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact165 : ¬(FirstCountableTopology (sp38)) :=
  propLogic16 _ _ _ Shared01.fact601 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact166 : ¬(SecondCountableTopology (sp38)) :=
  propLogic16 _ _ _ Shared01.fact606 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact167 : ¬(BaireSpace (sp38)) :=
  propLogic16 _ _ _ Shared01.fact583 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact168 : T0Space (sp38) :=
  propLogic73 _ _ _ Shared02.fact174 Shared01.fact612 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact169 : TopologyByExample.TDSpace (sp66) :=
  propLogic73 _ _ _ Shared02.fact167 Shared01.fact609 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact170 : T1Space (sp66) :=
  propLogic73 _ _ _ Shared02.fact638 Shared01.fact572 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact171 : TopologyByExample.KCSpace (sp66) :=
  propLogic73 _ _ _ Shared02.fact629 Shared01.fact590 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact172 : ¬(T2Space (sp66)) :=
  propLogic16 _ _ _ Shared00.fact558 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact173 : TopologyByExample.DSpace (sp66) :=
  propLogic73 _ _ _ Shared02.fact131 Shared01.fact596 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact174 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic73 _ _ _ Shared02.fact639 Shared01.fact591 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact175 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic16 _ _ _ Shared01.fact607 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact176 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic16 _ _ _ Shared00.fact523 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact177 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic16 _ _ _ Shared00.fact554 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact178 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic16 _ _ _ Shared00.fact527 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact179 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic16 _ _ _ Shared00.fact526 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact180 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic16 _ _ _ Shared01.fact593 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact181 : ¬(CompactSpace (sp66)) :=
  propLogic16 _ _ _ Shared01.fact577 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact182 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic16 _ _ _ Shared01.fact592 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact183 : ¬(PrespectralSpace (sp66)) :=
  propLogic16 _ _ _ Shared00.fact540 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact184 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic73 _ _ _ Shared02.fact630 Shared00.fact539 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact185 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic16 _ _ _ Shared00.fact552 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact186 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic16 _ _ _ Shared00.fact560 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact187 : ¬(Finite (sp66)) :=
  propLogic16 _ _ _ Shared00.fact548 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact188 : ¬(Countable (sp66)) :=
  propLogic21 _ _ _ Shared02.fact127 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact189 : ¬(FirstCountableTopology (sp66)) :=
  propLogic16 _ _ _ Shared01.fact600 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact190 : ¬(SecondCountableTopology (sp66)) :=
  propLogic16 _ _ _ Shared01.fact605 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact191 : ¬(BaireSpace (sp66)) :=
  propLogic16 _ _ _ Shared01.fact582 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact192 : T0Space (sp66) :=
  propLogic73 _ _ _ Shared02.fact174 Shared01.fact611 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact193 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic18 _ _ fact101 («conditional_rule.open-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition194 : Nonempty (sp51) := by
  have h398 : Nonempty TopologyByExample.SpecRealSpace := condition50
  let : Nonempty TopologyByExample.SpecRealSpace := h398
  have h397 : Nonempty (sp51) := inferInstance
  exact h397
private theorem fact195 : ¬(T1Space (sp27)) :=
  have _h399 : Nonempty (sp51) := condition194
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact196 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h402 : Nonempty (sp51) := condition194
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact197 : ¬(T2Space (sp27)) :=
  have _h405 : Nonempty (sp51) := condition194
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact198 : TopologyByExample.DSpace (sp27) :=
  propLogic6 _ _ fact105 («conditional_rule.open-extension-d-space» (X := (sp51)))
private theorem fact199 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic6 _ _ fact106 («conditional_rule.open-extension-well-filtered» (X := (sp51)))
private theorem fact200 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic18 _ _ fact107 («conditional_rule.open-extension-sober» (X := (sp51)))
private theorem fact201 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic18 _ _ fact108 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact202 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic18 _ _ fact109 («conditional_rule.open-extension-scott» (X := (sp51)))
private theorem fact203 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic18 _ _ fact110 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact204 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic18 _ _ fact111 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact205 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic18 _ _ fact112 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact206 : CompactSpace (sp27) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp51)))
private theorem fact207 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic18 _ _ fact114 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact208 : ¬(PrespectralSpace (sp27)) :=
  propLogic18 _ _ fact115 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact209 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic6 _ _ fact116 («conditional_rule.open-extension-coherent» (X := (sp51)))
private theorem fact210 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic18 _ _ fact117 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact211 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h434 : Nonempty (sp51) := condition194
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact212 : ¬(Finite (sp27)) :=
  propLogic18 _ _ fact119 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact213 : ¬(Countable (sp27)) :=
  propLogic18 _ _ fact120 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact214 : ¬(FirstCountableTopology (sp27)) :=
  propLogic18 _ _ fact121 («conditional_rule.open-extension-first-countable» (X := (sp51)))
private theorem fact215 : ¬(SecondCountableTopology (sp27)) :=
  propLogic18 _ _ fact122 («conditional_rule.open-extension-second-countable» (X := (sp51)))
private theorem fact216 : ¬(BaireSpace (sp27)) :=
  propLogic18 _ _ fact123 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact217 : T0Space (sp27) :=
  propLogic6 _ _ fact124 («conditional_rule.open-extension-t0» (X := (sp51)))
private theorem fact218 : TopologyByExample.TDSpace (sp40) :=
  propLogic6 _ _ fact169 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition219 : Nonempty ℝ := by
  have h453 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition220 : Nonempty (ℝ × ℝ) := by
  have h454 : Nonempty ℝ := condition219
  let : Nonempty ℝ := h454
  have h455 : Nonempty ℝ := condition219
  let : Nonempty ℝ := h455
  have h452 : Nonempty (ℝ × ℝ) := inferInstance
  exact h452
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition221 : Nonempty (sp66) := by
  have h456 : Nonempty (ℝ × ℝ) := condition220
  let : Nonempty (ℝ × ℝ) := h456
  have h451 : Nonempty (sp66) := inferInstance
  exact h451
private theorem fact222 : ¬(T1Space (sp40)) :=
  have _h457 : Nonempty (sp66) := condition221
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact223 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h460 : Nonempty (sp66) := condition221
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact224 : ¬(T2Space (sp40)) :=
  have _h463 : Nonempty (sp66) := condition221
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact225 : TopologyByExample.DSpace (sp40) :=
  propLogic6 _ _ fact173 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact226 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic6 _ _ fact174 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact227 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic18 _ _ fact175 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact228 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic18 _ _ fact176 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact229 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic18 _ _ fact177 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact230 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic18 _ _ fact178 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact231 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic18 _ _ fact179 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact232 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic18 _ _ fact180 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact233 : CompactSpace (sp40) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact234 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic18 _ _ fact182 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact235 : ¬(PrespectralSpace (sp40)) :=
  propLogic18 _ _ fact183 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact236 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic6 _ _ fact184 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact237 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic18 _ _ fact185 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact238 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h492 : Nonempty (sp66) := condition221
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact239 : ¬(Finite (sp40)) :=
  propLogic18 _ _ fact187 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact240 : ¬(Countable (sp40)) :=
  propLogic18 _ _ fact188 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact241 : ¬(FirstCountableTopology (sp40)) :=
  propLogic18 _ _ fact189 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact242 : ¬(SecondCountableTopology (sp40)) :=
  propLogic18 _ _ fact190 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact243 : ¬(BaireSpace (sp40)) :=
  propLogic18 _ _ fact191 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact244 : T0Space (sp40) :=
  propLogic6 _ _ fact192 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact245 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic28 _ _ _ Shared03.fact224 («conditional_rule.sum-t-d» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact246 : ¬(T1Space (sp15)) :=
  propLogic28 _ _ _ Shared02.fact1000 («conditional_rule.sum-t1» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact247 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic28 _ _ _ Shared02.fact989 («conditional_rule.sum-kc-space» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact248 : ¬(T2Space (sp15)) :=
  propLogic26 _ _ _ Shared00.fact558 («conditional_rule.sum-t2» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact249 : TopologyByExample.DSpace (sp15) :=
  propLogic30 _ _ _ Shared01.fact596 Shared02.fact984 («conditional_rule.sum-d-space» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact250 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic30 _ _ _ Shared01.fact591 Shared02.fact1004 («conditional_rule.sum-well-filtered» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact251 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic26 _ _ _ Shared01.fact607 («conditional_rule.sum-sober» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact252 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic26 _ _ _ Shared00.fact523 («conditional_rule.sum-alexandrov» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact253 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic26 _ _ _ Shared00.fact554 («conditional_rule.sum-scott» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact254 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic26 _ _ _ Shared00.fact527 («conditional_rule.sum-b-space» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact255 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic26 _ _ _ Shared00.fact526 («conditional_rule.sum-c-space» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact256 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic26 _ _ _ Shared01.fact593 («conditional_rule.sum-core-compact» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact257 : ¬(CompactSpace (sp15)) :=
  propLogic26 _ _ _ Shared01.fact577 («conditional_rule.sum-compact» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact258 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic26 _ _ _ Shared01.fact592 («conditional_rule.sum-locally-compact» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact259 : ¬(PrespectralSpace (sp15)) :=
  propLogic26 _ _ _ Shared00.fact540 («conditional_rule.sum-compact-open-basis» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact260 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic28 _ _ _ Shared03.fact164 («conditional_rule.sum-coherent» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact261 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic26 _ _ _ Shared00.fact552 («conditional_rule.sum-noetherian» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact262 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic26 _ _ _ Shared00.fact560 («conditional_rule.sum-zero-dimensional» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact263 : ¬(Finite (sp15)) :=
  propLogic26 _ _ _ Shared00.fact548 («conditional_rule.sum-finite» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact264 : Countable (sp15) :=
  propLogic30 _ _ _ Shared01.fact571 Shared03.fact185 («conditional_rule.sum-countable» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact265 : ¬(FirstCountableTopology (sp15)) :=
  propLogic26 _ _ _ Shared01.fact600 («conditional_rule.sum-first-countable» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact266 : ¬(SecondCountableTopology (sp15)) :=
  propLogic26 _ _ _ Shared01.fact605 («conditional_rule.sum-second-countable» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact267 : ¬(BaireSpace (sp15)) :=
  propLogic26 _ _ _ Shared01.fact582 («conditional_rule.sum-baire» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact268 : T0Space (sp15) :=
  propLogic30 _ _ _ Shared01.fact611 Shared03.fact229 («conditional_rule.sum-t0» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact269 : TopologyByExample.TDSpace (sp50) :=
  propLogic72 _ _ _ Shared02.fact1426 Shared01.fact609 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact270 : ¬(T1Space (sp50)) :=
  propLogic27 _ _ _ Shared03.fact989 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact271 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic27 _ _ _ Shared03.fact972 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact272 : ¬(T2Space (sp50)) :=
  propLogic31 _ _ _ Shared00.fact558 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact273 : TopologyByExample.DSpace (sp50) :=
  propLogic72 _ _ _ Shared03.fact964 Shared01.fact596 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact274 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic72 _ _ _ Shared03.fact993 Shared01.fact591 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact275 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic31 _ _ _ Shared01.fact607 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact276 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic31 _ _ _ Shared00.fact523 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact277 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic31 _ _ _ Shared00.fact554 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact278 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic31 _ _ _ Shared00.fact527 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact279 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic31 _ _ _ Shared00.fact526 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact280 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic31 _ _ _ Shared01.fact593 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact281 : ¬(CompactSpace (sp50)) :=
  propLogic31 _ _ _ Shared01.fact577 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact282 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic31 _ _ _ Shared01.fact592 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact283 : ¬(PrespectralSpace (sp50)) :=
  propLogic31 _ _ _ Shared00.fact540 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact284 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic27 _ _ _ Shared03.fact162 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact285 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic31 _ _ _ Shared00.fact552 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact286 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic31 _ _ _ Shared00.fact560 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact287 : ¬(Finite (sp50)) :=
  propLogic31 _ _ _ Shared00.fact548 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact288 : Countable (sp50) :=
  propLogic72 _ _ _ Shared03.fact184 Shared01.fact571 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact289 : ¬(FirstCountableTopology (sp50)) :=
  propLogic31 _ _ _ Shared01.fact600 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact290 : ¬(SecondCountableTopology (sp50)) :=
  propLogic31 _ _ _ Shared01.fact605 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact291 : ¬(BaireSpace (sp50)) :=
  propLogic31 _ _ _ Shared01.fact582 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact292 : T0Space (sp50) :=
  propLogic72 _ _ _ Shared03.fact228 Shared01.fact611 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact293 : TopologyByExample.TDSpace (sp45) :=
  propLogic72 _ _ _ Shared03.fact1084 Shared01.fact609 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact294 : T1Space (sp45) :=
  propLogic72 _ _ _ Shared03.fact1076 Shared01.fact572 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact295 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic27 _ _ _ Shared03.fact1080 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact296 : ¬(T2Space (sp45)) :=
  propLogic31 _ _ _ Shared00.fact558 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact297 : TopologyByExample.DSpace (sp45) :=
  propLogic72 _ _ _ Shared03.fact1077 Shared01.fact596 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact298 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic72 _ _ _ Shared03.fact1092 Shared01.fact591 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact299 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic31 _ _ _ Shared01.fact607 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact300 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic31 _ _ _ Shared00.fact523 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact301 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic31 _ _ _ Shared00.fact554 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact302 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic31 _ _ _ Shared00.fact527 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact303 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic31 _ _ _ Shared00.fact526 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact304 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic31 _ _ _ Shared01.fact593 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact305 : ¬(CompactSpace (sp45)) :=
  propLogic31 _ _ _ Shared01.fact577 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact306 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic31 _ _ _ Shared01.fact592 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact307 : ¬(PrespectralSpace (sp45)) :=
  propLogic31 _ _ _ Shared00.fact540 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact308 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic27 _ _ _ Shared03.fact1070 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact309 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic31 _ _ _ Shared00.fact552 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact310 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic31 _ _ _ Shared00.fact560 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact311 : ¬(Finite (sp45)) :=
  propLogic31 _ _ _ Shared00.fact548 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact312 : Countable (sp45) :=
  propLogic72 _ _ _ Shared03.fact1074 Shared01.fact571 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact313 : ¬(FirstCountableTopology (sp45)) :=
  propLogic31 _ _ _ Shared01.fact600 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact314 : ¬(SecondCountableTopology (sp45)) :=
  propLogic31 _ _ _ Shared01.fact605 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact315 : ¬(BaireSpace (sp45)) :=
  propLogic31 _ _ _ Shared01.fact582 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact316 : T0Space (sp45) :=
  propLogic72 _ _ _ Shared03.fact1087 Shared01.fact611 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact317 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic18 _ _ fact245 («conditional_rule.open-extension-t-d» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition318 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h655 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition319 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h657 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition320 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h656 : Nonempty TopologyByExample.PosetTwoZeros := condition318
  let : Nonempty TopologyByExample.PosetTwoZeros := h656
  have h658 : Nonempty TopologyByExample.NatTopScottSpace := condition319
  let : Nonempty TopologyByExample.NatTopScottSpace := h658
  have h654 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition321 : Nonempty (sp15) := by
  have h659 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition320
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h659
  have h653 : Nonempty (sp15) := inferInstance
  exact h653
private theorem fact322 : ¬(T1Space (sp5)) :=
  have _h660 : Nonempty (sp15) := condition321
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp15)))
private theorem fact323 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h663 : Nonempty (sp15) := condition321
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp15)))
private theorem fact324 : ¬(T2Space (sp5)) :=
  have _h666 : Nonempty (sp15) := condition321
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp15)))
private theorem fact325 : TopologyByExample.DSpace (sp5) :=
  propLogic6 _ _ fact249 («conditional_rule.open-extension-d-space» (X := (sp15)))
private theorem fact326 : TopologyByExample.WellFilteredSpace (sp5) :=
  propLogic6 _ _ fact250 («conditional_rule.open-extension-well-filtered» (X := (sp15)))
private theorem fact327 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic18 _ _ fact251 («conditional_rule.open-extension-sober» (X := (sp15)))
private theorem fact328 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic18 _ _ fact252 («conditional_rule.open-extension-alexandrov» (X := (sp15)))
private theorem fact329 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic18 _ _ fact253 («conditional_rule.open-extension-scott» (X := (sp15)))
private theorem fact330 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic18 _ _ fact254 («conditional_rule.open-extension-b-space» (X := (sp15)))
private theorem fact331 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic18 _ _ fact255 («conditional_rule.open-extension-c-space» (X := (sp15)))
private theorem fact332 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic18 _ _ fact256 («conditional_rule.open-extension-core-compact» (X := (sp15)))
private theorem fact333 : CompactSpace (sp5) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp15)))
private theorem fact334 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic18 _ _ fact258 («conditional_rule.open-extension-locally-compact» (X := (sp15)))
private theorem fact335 : ¬(PrespectralSpace (sp5)) :=
  propLogic18 _ _ fact259 («conditional_rule.open-extension-compact-open-basis» (X := (sp15)))
private theorem fact336 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic18 _ _ fact260 («conditional_rule.open-extension-coherent» (X := (sp15)))
private theorem fact337 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic18 _ _ fact261 («conditional_rule.open-extension-noetherian» (X := (sp15)))
private theorem fact338 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h695 : Nonempty (sp15) := condition321
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact339 : ¬(Finite (sp5)) :=
  propLogic18 _ _ fact263 («conditional_rule.open-extension-finite» (X := (sp15)))
private theorem fact340 : Countable (sp5) :=
  propLogic6 _ _ fact264 («conditional_rule.open-extension-countable» (X := (sp15)))
private theorem fact341 : ¬(FirstCountableTopology (sp5)) :=
  propLogic18 _ _ fact265 («conditional_rule.open-extension-first-countable» (X := (sp15)))
private theorem fact342 : ¬(SecondCountableTopology (sp5)) :=
  propLogic18 _ _ fact266 («conditional_rule.open-extension-second-countable» (X := (sp15)))
private theorem fact343 : ¬(BaireSpace (sp5)) :=
  propLogic18 _ _ fact267 («conditional_rule.open-extension-baire» (X := (sp15)))
private theorem fact344 : T0Space (sp5) :=
  propLogic6 _ _ fact268 («conditional_rule.open-extension-t0» (X := (sp15)))
private theorem fact345 : TopologyByExample.TDSpace (sp26) :=
  propLogic6 _ _ fact269 («conditional_rule.open-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition346 : Nonempty (sp50) := by
  have h713 : Nonempty TopologyByExample.PosetTwoZeros := condition318
  let : Nonempty TopologyByExample.PosetTwoZeros := h713
  have h712 : Nonempty (sp50) := inferInstance
  exact h712
private theorem fact347 : ¬(T1Space (sp26)) :=
  have _h714 : Nonempty (sp50) := condition346
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp50)))
private theorem fact348 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h717 : Nonempty (sp50) := condition346
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp50)))
private theorem fact349 : ¬(T2Space (sp26)) :=
  have _h720 : Nonempty (sp50) := condition346
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp50)))
private theorem fact350 : TopologyByExample.DSpace (sp26) :=
  propLogic6 _ _ fact273 («conditional_rule.open-extension-d-space» (X := (sp50)))
private theorem fact351 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic6 _ _ fact274 («conditional_rule.open-extension-well-filtered» (X := (sp50)))
private theorem fact352 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic18 _ _ fact275 («conditional_rule.open-extension-sober» (X := (sp50)))
private theorem fact353 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic18 _ _ fact276 («conditional_rule.open-extension-alexandrov» (X := (sp50)))
private theorem fact354 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic18 _ _ fact277 («conditional_rule.open-extension-scott» (X := (sp50)))
private theorem fact355 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic18 _ _ fact278 («conditional_rule.open-extension-b-space» (X := (sp50)))
private theorem fact356 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic18 _ _ fact279 («conditional_rule.open-extension-c-space» (X := (sp50)))
private theorem fact357 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic18 _ _ fact280 («conditional_rule.open-extension-core-compact» (X := (sp50)))
private theorem fact358 : CompactSpace (sp26) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp50)))
private theorem fact359 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic18 _ _ fact282 («conditional_rule.open-extension-locally-compact» (X := (sp50)))
private theorem fact360 : ¬(PrespectralSpace (sp26)) :=
  propLogic18 _ _ fact283 («conditional_rule.open-extension-compact-open-basis» (X := (sp50)))
private theorem fact361 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic18 _ _ fact284 («conditional_rule.open-extension-coherent» (X := (sp50)))
private theorem fact362 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic18 _ _ fact285 («conditional_rule.open-extension-noetherian» (X := (sp50)))
private theorem fact363 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h749 : Nonempty (sp50) := condition346
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact364 : ¬(Finite (sp26)) :=
  propLogic18 _ _ fact287 («conditional_rule.open-extension-finite» (X := (sp50)))
private theorem fact365 : Countable (sp26) :=
  propLogic6 _ _ fact288 («conditional_rule.open-extension-countable» (X := (sp50)))
private theorem fact366 : ¬(FirstCountableTopology (sp26)) :=
  propLogic18 _ _ fact289 («conditional_rule.open-extension-first-countable» (X := (sp50)))
private theorem fact367 : ¬(SecondCountableTopology (sp26)) :=
  propLogic18 _ _ fact290 («conditional_rule.open-extension-second-countable» (X := (sp50)))
private theorem fact368 : ¬(BaireSpace (sp26)) :=
  propLogic18 _ _ fact291 («conditional_rule.open-extension-baire» (X := (sp50)))
private theorem fact369 : T0Space (sp26) :=
  propLogic6 _ _ fact292 («conditional_rule.open-extension-t0» (X := (sp50)))
private theorem fact370 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic27 _ _ _ Shared03.fact138 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact371 : ¬(T1Space (sp44)) :=
  propLogic27 _ _ _ Shared03.fact455 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact372 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic27 _ _ _ Shared03.fact453 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact373 : ¬(T2Space (sp44)) :=
  propLogic31 _ _ _ Shared00.fact558 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact374 : TopologyByExample.DSpace (sp44) :=
  propLogic72 _ _ _ Shared03.fact444 Shared01.fact596 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact375 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic72 _ _ _ Shared03.fact446 Shared01.fact591 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact376 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic31 _ _ _ Shared01.fact607 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact377 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic31 _ _ _ Shared00.fact523 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact378 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact554 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact379 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact527 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact380 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact526 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact381 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic31 _ _ _ Shared01.fact593 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact382 : ¬(CompactSpace (sp44)) :=
  propLogic31 _ _ _ Shared01.fact577 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact383 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic31 _ _ _ Shared01.fact592 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact384 : ¬(PrespectralSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact540 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact385 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic72 _ _ _ Shared03.fact448 Shared00.fact539 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact386 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact552 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact387 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact560 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact388 : ¬(Finite (sp44)) :=
  propLogic31 _ _ _ Shared00.fact548 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact389 : Countable (sp44) :=
  propLogic72 _ _ _ Shared03.fact104 Shared01.fact571 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact390 : ¬(FirstCountableTopology (sp44)) :=
  propLogic31 _ _ _ Shared01.fact600 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact391 : ¬(SecondCountableTopology (sp44)) :=
  propLogic31 _ _ _ Shared01.fact605 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact392 : ¬(BaireSpace (sp44)) :=
  propLogic31 _ _ _ Shared01.fact582 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact393 : T0Space (sp44) :=
  propLogic72 _ _ _ Shared03.fact142 Shared01.fact611 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact394 : TopologyByExample.TDSpace (sp42) :=
  propLogic73 _ _ _ Shared03.fact1085 Shared01.fact610 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp55)))
private theorem fact395 : ¬(T1Space (sp42)) :=
  propLogic16 _ _ _ Shared01.fact613 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp55)))
private theorem fact396 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic16 _ _ _ fact128 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp55)))
private theorem fact397 : ¬(T2Space (sp42)) :=
  propLogic16 _ _ _ fact133 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp55)))
private theorem fact398 : TopologyByExample.DSpace (sp42) :=
  propLogic73 _ _ _ Shared03.fact1078 Shared01.fact597 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp55)))
private theorem fact399 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic73 _ _ _ Shared03.fact1094 Shared01.fact614 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp55)))
private theorem fact400 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic16 _ _ _ Shared01.fact608 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp55)))
private theorem fact401 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic16 _ _ _ fact138 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp55)))
private theorem fact402 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic16 _ _ _ fact140 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp55)))
private theorem fact403 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic16 _ _ _ fact142 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp55)))
private theorem fact404 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic16 _ _ _ fact144 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp55)))
private theorem fact405 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic16 _ _ _ Shared01.fact594 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp55)))
private theorem fact406 : ¬(CompactSpace (sp42)) :=
  propLogic21 _ _ _ Shared02.fact518 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp55)))
private theorem fact407 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic16 _ _ _ Shared01.fact602 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp55)))
private theorem fact408 : ¬(PrespectralSpace (sp42)) :=
  propLogic16 _ _ _ fact149 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp55)))
private theorem fact409 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic73 _ _ _ Shared01.fact1062 fact151 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp55)))
private theorem fact410 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic16 _ _ _ fact153 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp55)))
private theorem fact411 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic16 _ _ _ fact160 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp55)))
private theorem fact412 : ¬(Finite (sp42)) :=
  propLogic16 _ _ _ fact162 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp55)))
private theorem fact413 : Countable (sp42) :=
  propLogic73 _ _ _ Shared03.fact887 Shared01.fact595 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp55)))
private theorem fact414 : ¬(FirstCountableTopology (sp42)) :=
  propLogic16 _ _ _ Shared01.fact601 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp55)))
private theorem fact415 : ¬(SecondCountableTopology (sp42)) :=
  propLogic16 _ _ _ Shared01.fact606 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp55)))
private theorem fact416 : ¬(BaireSpace (sp42)) :=
  propLogic16 _ _ _ Shared01.fact583 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp55)))
private theorem fact417 : T0Space (sp42) :=
  propLogic73 _ _ _ Shared03.fact923 Shared01.fact612 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp55)))
private theorem fact418 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic18 _ _ fact370 («conditional_rule.open-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition419 : Nonempty (sp44) := by
  have h863 : Nonempty TopologyByExample.NatTopScottSpace := condition319
  let : Nonempty TopologyByExample.NatTopScottSpace := h863
  have h862 : Nonempty (sp44) := inferInstance
  exact h862
private theorem fact420 : ¬(T1Space (sp21)) :=
  have _h864 : Nonempty (sp44) := condition419
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact421 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h867 : Nonempty (sp44) := condition419
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact422 : ¬(T2Space (sp21)) :=
  have _h870 : Nonempty (sp44) := condition419
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact423 : TopologyByExample.DSpace (sp21) :=
  propLogic6 _ _ fact374 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact424 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic6 _ _ fact375 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact425 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic18 _ _ fact376 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact426 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic18 _ _ fact377 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact427 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic18 _ _ fact378 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact428 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic18 _ _ fact379 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact429 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic18 _ _ fact380 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact430 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic18 _ _ fact381 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact431 : CompactSpace (sp21) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact432 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic18 _ _ fact383 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact433 : ¬(PrespectralSpace (sp21)) :=
  propLogic18 _ _ fact384 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact434 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic6 _ _ fact385 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact435 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic18 _ _ fact386 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact436 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h899 : Nonempty (sp44) := condition419
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact437 : ¬(Finite (sp21)) :=
  propLogic18 _ _ fact388 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact438 : Countable (sp21) :=
  propLogic6 _ _ fact389 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact439 : ¬(FirstCountableTopology (sp21)) :=
  propLogic18 _ _ fact390 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact440 : ¬(SecondCountableTopology (sp21)) :=
  propLogic18 _ _ fact391 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact441 : ¬(BaireSpace (sp21)) :=
  propLogic18 _ _ fact392 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact442 : T0Space (sp21) :=
  propLogic6 _ _ fact393 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact443 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic16 _ _ _ Shared00.fact1032 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact444 : ¬(T1Space (sp36)) :=
  propLogic16 _ _ _ Shared00.fact1035 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact445 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic16 _ _ _ Shared00.fact1025 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact446 : ¬(T2Space (sp36)) :=
  propLogic16 _ _ _ Shared00.fact1037 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact447 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic16 _ _ _ Shared00.fact1020 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact448 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic16 _ _ _ Shared00.fact1038 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact449 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic16 _ _ _ Shared00.fact1030 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact450 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace
private theorem fact451 : PreconnectedSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact450 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact452 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
private theorem fact453 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact452 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact454 : ¬(TopologyByExample.PSpace TopologyByExample.HalfDisc) :=
  propLogic62 _ _ _ fact451 fact453 (fun _ _ ↦ «conditional_rule.p-space-connected-strongly-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact455 : ¬(AlexandrovDiscrete TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact454 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact456 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic21 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact457 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
private theorem fact458 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact457 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
private theorem fact459 : T25Space TopologyByExample.HalfDisc :=
  propLogic4 _ _ fact458 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
private theorem fact460 : T2Space TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact459 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact461 : T1Space TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact460 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact462 : TopologyByExample.TDSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact461 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact463 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc) :=
  propLogic7 _ _ _ fact462 fact455 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact464 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic21 _ _ _ fact463 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact465 : TopologyByExample.KCSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact460 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.HalfDisc)))
private theorem fact466 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace
private theorem fact467 : ¬(RegularSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact466 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HalfDisc)))
private theorem fact468 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact467 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact469 : ¬(ZeroDimensionalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact468 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact470 : ¬(PrespectralSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ _ fact465 fact469 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact471 : ¬(TopologyByExample.BSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact470 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact472 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic21 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact473 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic36 _ _ _ fact460 fact467 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact474 : ¬(LocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact473 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact475 : ¬(TopologyByExample.CSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact474 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact476 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic21 _ _ _ fact475 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact477 : TopologyByExample.SoberSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact460 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact478 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc) :=
  propLogic25 _ _ _ fact477 fact474 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact479 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic21 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact480 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact452 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact481 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact480 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact482 : ¬(CompactSpace (sp36)) :=
  propLogic21 _ _ _ fact481 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact483 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic21 _ _ _ fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact484 : ¬(PrespectralSpace (sp36)) :=
  propLogic21 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact485 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic16 _ _ _ Shared00.fact1014 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact486 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact481 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact487 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic21 _ _ _ fact486 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact488 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic21 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact489 : ¬(Finite TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact481 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact490 : ¬(Finite (sp36)) :=
  propLogic21 _ _ _ fact489 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact491 : Cardinal.mk TopologyByExample.HalfDisc = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.halfDisc
private theorem fact492 : ¬(Cardinal.mk TopologyByExample.HalfDisc < Cardinal.continuum) :=
  propLogic89 _ _ fact491 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact493 : ¬(Countable TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact492 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)))
private theorem fact494 : ¬(Countable (sp36)) :=
  propLogic21 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact495 : FirstCountableTopology TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.firstCountableTopology
private theorem fact496 : FirstCountableTopology (sp36) :=
  propLogic73 _ _ _ fact495 Shared00.fact1023 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact497 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
private theorem fact498 : ¬(∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic89 _ _ fact497 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact499 : ¬(LindelofSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact498 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.HalfDisc)))
private theorem fact500 : ¬(SecondCountableTopology TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact499 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HalfDisc)))
private theorem fact501 : ¬(SecondCountableTopology (sp36)) :=
  propLogic21 _ _ _ fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact502 : ¬(BaireSpace (sp36)) :=
  propLogic16 _ _ _ Shared00.fact1013 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact503 : T0Space TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact461 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact504 : T0Space (sp36) :=
  propLogic73 _ _ _ fact503 Shared00.fact1033 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact505 : TopologyByExample.TDSpace (sp49) :=
  propLogic73 _ _ _ fact462 Shared00.fact1072 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact506 : ¬(T1Space (sp49)) :=
  propLogic16 _ _ _ Shared00.fact1075 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact507 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic16 _ _ _ Shared00.fact1061 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact508 : ¬(T2Space (sp49)) :=
  propLogic16 _ _ _ Shared00.fact1077 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact509 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic16 _ _ _ Shared00.fact1053 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact510 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic16 _ _ _ Shared00.fact1078 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact511 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic16 _ _ _ Shared00.fact1070 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact512 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic21 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact513 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic21 _ _ _ fact463 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact514 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic21 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact515 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic21 _ _ _ fact475 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact516 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic21 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact517 : ¬(CompactSpace (sp49)) :=
  propLogic21 _ _ _ fact481 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact518 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic21 _ _ _ fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact519 : ¬(PrespectralSpace (sp49)) :=
  propLogic21 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact520 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic16 _ _ _ Shared00.fact1047 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact521 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic21 _ _ _ fact486 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact522 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic21 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact523 : ¬(Finite (sp49)) :=
  propLogic21 _ _ _ fact489 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact524 : ¬(Countable (sp49)) :=
  propLogic21 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact525 : FirstCountableTopology (sp49) :=
  propLogic73 _ _ _ fact495 Shared00.fact1059 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact526 : ¬(SecondCountableTopology (sp49)) :=
  propLogic21 _ _ _ fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact527 : ¬(BaireSpace (sp49)) :=
  propLogic16 _ _ _ Shared00.fact1044 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact528 : T0Space (sp49) :=
  propLogic73 _ _ _ fact503 Shared00.fact1073 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact529 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic16 _ _ _ Shared03.fact749 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact530 : ¬(T1Space (sp16)) :=
  propLogic16 _ _ _ Shared03.fact751 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact531 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic16 _ _ _ Shared03.fact743 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact532 : ¬(T2Space (sp16)) :=
  propLogic16 _ _ _ Shared03.fact753 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact533 : TopologyByExample.DSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact461 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact534 : TopologyByExample.DSpace (sp65) :=
  propLogic20 _ _ _ fact533 Shared03.fact556 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact535 : TopologyByExample.DSpace (sp16) :=
  propLogic73 _ _ _ fact534 Shared03.fact736 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact536 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic16 _ _ _ Shared03.fact754 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact537 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic16 _ _ _ Shared03.fact748 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact538 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic16 _ _ _ Shared03.fact719 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact539 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic16 _ _ _ Shared03.fact746 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact540 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic16 _ _ _ Shared03.fact722 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact541 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic16 _ _ _ Shared03.fact724 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition542 : Nonempty TopologyByExample.HalfDisc := by
  have h1099 : Nonempty TopologyByExample.HalfDisc := inferInstance
  exact h1099
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition543 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1101 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1101
private theorem fact544 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  have _h1100 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h1102 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic21 _ _ _ fact478 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact545 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic21 _ _ _ fact544 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact546 : ¬(CompactSpace (sp65)) :=
  have _h1107 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h1108 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic21 _ _ _ fact481 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact547 : ¬(CompactSpace (sp16)) :=
  propLogic21 _ _ _ fact546 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact548 : ¬(LocallyCompactSpace (sp65)) :=
  have _h1113 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h1114 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic117 _ _ _ fact474 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact549 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic21 _ _ _ fact548 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact550 : ¬(PrespectralSpace (sp65)) :=
  have _h1119 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h1120 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic21 _ _ _ fact470 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact551 : ¬(PrespectralSpace (sp16)) :=
  propLogic21 _ _ _ fact550 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact552 : ¬(TopologyByExample.CoherentSpace (sp65)) :=
  have _h1125 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h1126 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic61 _ _ _ _ _ Shared03.fact549 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact553 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic21 _ _ _ fact552 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact554 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h1131 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h1132 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic16 _ _ _ Shared03.fact570 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact555 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic21 _ _ _ fact554 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact556 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic16 _ _ _ Shared03.fact757 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact557 : ¬(Finite (sp16)) :=
  propLogic16 _ _ _ Shared03.fact740 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact558 : ¬(Countable (sp65)) :=
  have _h1141 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h1142 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic16 _ _ _ Shared03.fact552 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact559 : ¬(Countable (sp16)) :=
  propLogic21 _ _ _ fact558 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact560 : FirstCountableTopology (sp65) :=
  propLogic20 _ _ _ fact495 Shared03.fact565 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact561 : FirstCountableTopology (sp16) :=
  propLogic73 _ _ _ fact560 Shared03.fact741 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact562 : ¬(SecondCountableTopology (sp65)) :=
  have _h1151 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic10 _ _ fact500 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact563 : ¬(SecondCountableTopology (sp16)) :=
  propLogic21 _ _ _ fact562 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact564 : ¬(BaireSpace (sp16)) :=
  propLogic16 _ _ _ Shared03.fact723 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact565 : T0Space (sp65) :=
  propLogic20 _ _ _ fact503 Shared03.fact587 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact566 : T0Space (sp16) :=
  propLogic73 _ _ _ fact565 Shared03.fact750 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact567 : TopologyByExample.TDSpace (sp41) :=
  propLogic30 _ _ _ fact462 Shared02.fact837 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact568 : ¬(T1Space (sp41)) :=
  propLogic28 _ _ _ Shared02.fact839 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact569 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic28 _ _ _ Shared02.fact830 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact570 : ¬(T2Space (sp41)) :=
  propLogic28 _ _ _ Shared02.fact841 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact571 : TopologyByExample.DSpace (sp41) :=
  propLogic30 _ _ _ fact533 Shared02.fact823 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact572 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic28 _ _ _ Shared02.fact842 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact573 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic28 _ _ _ Shared02.fact836 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact574 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic26 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact575 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic26 _ _ _ fact463 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact576 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic26 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact577 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic26 _ _ _ fact475 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact578 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic26 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact579 : ¬(CompactSpace (sp41)) :=
  propLogic26 _ _ _ fact481 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact580 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic26 _ _ _ fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact581 : ¬(PrespectralSpace (sp41)) :=
  propLogic26 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact582 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic28 _ _ _ Shared02.fact819 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact583 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic26 _ _ _ fact486 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact584 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic26 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact585 : ¬(Finite (sp41)) :=
  propLogic26 _ _ _ fact489 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact586 : ¬(Countable (sp41)) :=
  propLogic26 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact587 : FirstCountableTopology (sp41) :=
  propLogic30 _ _ _ fact495 Shared02.fact828 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact588 : ¬(SecondCountableTopology (sp41)) :=
  propLogic26 _ _ _ fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact589 : ¬(BaireSpace (sp41)) :=
  propLogic28 _ _ _ Shared02.fact817 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact590 : T0Space (sp41) :=
  propLogic30 _ _ _ fact503 Shared02.fact838 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact591 : TopologyByExample.TDSpace (sp52) :=
  propLogic30 _ _ _ fact462 Shared03.fact584 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact592 : T1Space (sp52) :=
  propLogic30 _ _ _ fact461 Shared02.fact803 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact593 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic28 _ _ _ Shared02.fact789 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact594 : ¬(T2Space (sp52)) :=
  propLogic28 _ _ _ Shared02.fact805 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact595 : TopologyByExample.DSpace (sp52) :=
  propLogic30 _ _ _ fact533 Shared03.fact557 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact596 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact592 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact597 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact580 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact598 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic26 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact599 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic26 _ _ _ fact463 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact600 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic26 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact601 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic26 _ _ _ fact475 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact602 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic26 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact603 : ¬(CompactSpace (sp52)) :=
  propLogic26 _ _ _ fact481 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact604 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic26 _ _ _ fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact605 : ¬(PrespectralSpace (sp52)) :=
  propLogic26 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact606 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact550 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact607 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic26 _ _ _ fact486 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact608 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic26 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact609 : ¬(Finite (sp52)) :=
  propLogic26 _ _ _ fact489 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact610 : ¬(Countable (sp52)) :=
  propLogic26 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact611 : FirstCountableTopology (sp52) :=
  propLogic30 _ _ _ fact495 Shared03.fact566 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact612 : ¬(SecondCountableTopology (sp52)) :=
  propLogic26 _ _ _ fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact613 : ¬(BaireSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact545 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact614 : T0Space (sp52) :=
  propLogic30 _ _ _ fact503 Shared03.fact588 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact615 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic18 _ _ fact443 («conditional_rule.open-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition616 : Nonempty (sp36) := by
  have h1260 : Nonempty TopologyByExample.HalfDisc := condition542
  let : Nonempty TopologyByExample.HalfDisc := h1260
  have h1259 : Nonempty (sp36) := inferInstance
  exact h1259
private theorem fact617 : ¬(T1Space (sp14)) :=
  have _h1261 : Nonempty (sp36) := condition616
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp36)))
private theorem fact618 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h1264 : Nonempty (sp36) := condition616
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp36)))
private theorem fact619 : ¬(T2Space (sp14)) :=
  have _h1267 : Nonempty (sp36) := condition616
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp36)))
private theorem fact620 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic18 _ _ fact447 («conditional_rule.open-extension-d-space» (X := (sp36)))
private theorem fact621 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic18 _ _ fact448 («conditional_rule.open-extension-well-filtered» (X := (sp36)))
private theorem fact622 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic18 _ _ fact449 («conditional_rule.open-extension-sober» (X := (sp36)))
private theorem fact623 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic18 _ _ fact456 («conditional_rule.open-extension-alexandrov» (X := (sp36)))
private theorem fact624 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic18 _ _ fact464 («conditional_rule.open-extension-scott» (X := (sp36)))
private theorem fact625 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic18 _ _ fact472 («conditional_rule.open-extension-b-space» (X := (sp36)))
private theorem fact626 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic18 _ _ fact476 («conditional_rule.open-extension-c-space» (X := (sp36)))
private theorem fact627 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic18 _ _ fact479 («conditional_rule.open-extension-core-compact» (X := (sp36)))
private theorem fact628 : CompactSpace (sp14) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp36)))
private theorem fact629 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic18 _ _ fact483 («conditional_rule.open-extension-locally-compact» (X := (sp36)))
private theorem fact630 : ¬(PrespectralSpace (sp14)) :=
  propLogic18 _ _ fact484 («conditional_rule.open-extension-compact-open-basis» (X := (sp36)))
private theorem fact631 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic18 _ _ fact485 («conditional_rule.open-extension-coherent» (X := (sp36)))
private theorem fact632 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic18 _ _ fact487 («conditional_rule.open-extension-noetherian» (X := (sp36)))
private theorem fact633 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h1296 : Nonempty (sp36) := condition616
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact634 : ¬(Finite (sp14)) :=
  propLogic18 _ _ fact490 («conditional_rule.open-extension-finite» (X := (sp36)))
private theorem fact635 : ¬(Countable (sp14)) :=
  propLogic18 _ _ fact494 («conditional_rule.open-extension-countable» (X := (sp36)))
private theorem fact636 : FirstCountableTopology (sp14) :=
  propLogic6 _ _ fact496 («conditional_rule.open-extension-first-countable» (X := (sp36)))
private theorem fact637 : ¬(SecondCountableTopology (sp14)) :=
  propLogic18 _ _ fact501 («conditional_rule.open-extension-second-countable» (X := (sp36)))
private theorem fact638 : ¬(BaireSpace (sp14)) :=
  propLogic18 _ _ fact502 («conditional_rule.open-extension-baire» (X := (sp36)))
private theorem fact639 : T0Space (sp14) :=
  propLogic6 _ _ fact504 («conditional_rule.open-extension-t0» (X := (sp36)))
private theorem fact640 : TopologyByExample.TDSpace (sp25) :=
  propLogic6 _ _ fact505 («conditional_rule.open-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition641 : Nonempty (sp49) := by
  have h1314 : Nonempty TopologyByExample.HalfDisc := condition542
  let : Nonempty TopologyByExample.HalfDisc := h1314
  have h1313 : Nonempty (sp49) := inferInstance
  exact h1313
private theorem fact642 : ¬(T1Space (sp25)) :=
  have _h1315 : Nonempty (sp49) := condition641
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact643 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h1318 : Nonempty (sp49) := condition641
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact644 : ¬(T2Space (sp25)) :=
  have _h1321 : Nonempty (sp49) := condition641
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact645 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic18 _ _ fact509 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact646 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic18 _ _ fact510 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact647 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic18 _ _ fact511 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact648 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic18 _ _ fact512 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact649 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic18 _ _ fact513 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact650 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic18 _ _ fact514 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact651 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic18 _ _ fact515 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact652 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic18 _ _ fact516 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact653 : CompactSpace (sp25) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact654 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic18 _ _ fact518 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact655 : ¬(PrespectralSpace (sp25)) :=
  propLogic18 _ _ fact519 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact656 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic18 _ _ fact520 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact657 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic18 _ _ fact521 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact658 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h1350 : Nonempty (sp49) := condition641
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact659 : ¬(Finite (sp25)) :=
  propLogic18 _ _ fact523 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact660 : ¬(Countable (sp25)) :=
  propLogic18 _ _ fact524 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact661 : FirstCountableTopology (sp25) :=
  propLogic6 _ _ fact525 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact662 : ¬(SecondCountableTopology (sp25)) :=
  propLogic18 _ _ fact526 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact663 : ¬(BaireSpace (sp25)) :=
  propLogic18 _ _ fact527 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact664 : T0Space (sp25) :=
  propLogic6 _ _ fact528 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact665 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic18 _ _ fact529 («conditional_rule.open-extension-t-d» (X := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition666 : Nonempty (sp65) := by
  have h1369 : Nonempty TopologyByExample.HalfDisc := condition542
  let : Nonempty TopologyByExample.HalfDisc := h1369
  have h1370 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1370
  have h1368 : Nonempty (sp65) := inferInstance
  exact h1368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition667 : Nonempty (sp16) := by
  have h1371 : Nonempty (sp65) := condition666
  let : Nonempty (sp65) := h1371
  have h1367 : Nonempty (sp16) := inferInstance
  exact h1367
private theorem fact668 : ¬(T1Space (sp6)) :=
  have _h1372 : Nonempty (sp16) := condition667
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp16)))
private theorem fact669 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h1375 : Nonempty (sp16) := condition667
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp16)))
private theorem fact670 : ¬(T2Space (sp6)) :=
  have _h1378 : Nonempty (sp16) := condition667
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp16)))
private theorem fact671 : TopologyByExample.DSpace (sp6) :=
  propLogic6 _ _ fact535 («conditional_rule.open-extension-d-space» (X := (sp16)))
private theorem fact672 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic18 _ _ fact536 («conditional_rule.open-extension-well-filtered» (X := (sp16)))
private theorem fact673 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic18 _ _ fact537 («conditional_rule.open-extension-sober» (X := (sp16)))
private theorem fact674 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic18 _ _ fact538 («conditional_rule.open-extension-alexandrov» (X := (sp16)))
private theorem fact675 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic18 _ _ fact539 («conditional_rule.open-extension-scott» (X := (sp16)))
private theorem fact676 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic18 _ _ fact540 («conditional_rule.open-extension-b-space» (X := (sp16)))
private theorem fact677 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic18 _ _ fact541 («conditional_rule.open-extension-c-space» (X := (sp16)))
private theorem fact678 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic18 _ _ fact545 («conditional_rule.open-extension-core-compact» (X := (sp16)))
private theorem fact679 : CompactSpace (sp6) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp16)))
private theorem fact680 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic18 _ _ fact549 («conditional_rule.open-extension-locally-compact» (X := (sp16)))
private theorem fact681 : ¬(PrespectralSpace (sp6)) :=
  propLogic18 _ _ fact551 («conditional_rule.open-extension-compact-open-basis» (X := (sp16)))
private theorem fact682 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic18 _ _ fact553 («conditional_rule.open-extension-coherent» (X := (sp16)))
private theorem fact683 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic18 _ _ fact555 («conditional_rule.open-extension-noetherian» (X := (sp16)))
private theorem fact684 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h1407 : Nonempty (sp16) := condition667
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact685 : ¬(Finite (sp6)) :=
  propLogic18 _ _ fact557 («conditional_rule.open-extension-finite» (X := (sp16)))
private theorem fact686 : ¬(Countable (sp6)) :=
  propLogic18 _ _ fact559 («conditional_rule.open-extension-countable» (X := (sp16)))
private theorem fact687 : FirstCountableTopology (sp6) :=
  propLogic6 _ _ fact561 («conditional_rule.open-extension-first-countable» (X := (sp16)))
private theorem fact688 : ¬(SecondCountableTopology (sp6)) :=
  propLogic18 _ _ fact563 («conditional_rule.open-extension-second-countable» (X := (sp16)))
private theorem fact689 : ¬(BaireSpace (sp6)) :=
  propLogic18 _ _ fact564 («conditional_rule.open-extension-baire» (X := (sp16)))
private theorem fact690 : T0Space (sp6) :=
  propLogic6 _ _ fact566 («conditional_rule.open-extension-t0» (X := (sp16)))
private theorem fact691 : TopologyByExample.TDSpace (sp28) :=
  propLogic6 _ _ fact591 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition692 : Nonempty (sp52) := by
  have h1425 : Nonempty TopologyByExample.HalfDisc := condition542
  let : Nonempty TopologyByExample.HalfDisc := h1425
  have h1424 : Nonempty (sp52) := inferInstance
  exact h1424
private theorem fact693 : ¬(T1Space (sp28)) :=
  have _h1426 : Nonempty (sp52) := condition692
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact694 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h1429 : Nonempty (sp52) := condition692
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact695 : ¬(T2Space (sp28)) :=
  have _h1432 : Nonempty (sp52) := condition692
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact696 : TopologyByExample.DSpace (sp28) :=
  propLogic6 _ _ fact595 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact697 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic18 _ _ fact596 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact698 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic18 _ _ fact597 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact699 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic18 _ _ fact598 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact700 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic18 _ _ fact599 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact701 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic18 _ _ fact600 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact702 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic18 _ _ fact601 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact703 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic18 _ _ fact602 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact704 : CompactSpace (sp28) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact705 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic18 _ _ fact604 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact706 : ¬(PrespectralSpace (sp28)) :=
  propLogic18 _ _ fact605 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact707 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic18 _ _ fact606 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact708 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic18 _ _ fact607 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact709 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h1461 : Nonempty (sp52) := condition692
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact710 : ¬(Finite (sp28)) :=
  propLogic18 _ _ fact609 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact711 : ¬(Countable (sp28)) :=
  propLogic18 _ _ fact610 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact712 : FirstCountableTopology (sp28) :=
  propLogic6 _ _ fact611 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact713 : ¬(SecondCountableTopology (sp28)) :=
  propLogic18 _ _ fact612 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact714 : ¬(BaireSpace (sp28)) :=
  propLogic18 _ _ fact613 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact715 : T0Space (sp28) :=
  propLogic6 _ _ fact614 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact716 : ¬(TopologyByExample.TDSpace (sp68)) :=
  propLogic31 _ _ _ Shared03.fact1135 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact717 : ¬(T1Space (sp68)) :=
  propLogic31 _ _ _ Shared03.fact1136 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact718 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic31 _ _ _ Shared03.fact1131 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact719 : ¬(T2Space (sp68)) :=
  propLogic31 _ _ _ Shared03.fact1137 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact720 : ¬(TopologyByExample.DSpace (sp68)) :=
  propLogic31 _ _ _ Shared03.fact1127 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact721 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic31 _ _ _ Shared03.fact1130 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact722 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic31 _ _ _ Shared03.fact1134 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact723 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic27 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact724 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic27 _ _ _ fact463 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact725 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic27 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact726 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic27 _ _ _ fact475 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact727 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic27 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact728 : ¬(CompactSpace (sp68)) :=
  propLogic27 _ _ _ fact481 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact729 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic27 _ _ _ fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact730 : ¬(PrespectralSpace (sp68)) :=
  propLogic27 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact731 : TopologyByExample.CoherentSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact465 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact732 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic72 _ _ _ fact731 Shared03.fact1123 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact733 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic27 _ _ _ fact486 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact734 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic27 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact735 : ¬(Finite (sp68)) :=
  propLogic27 _ _ _ fact489 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact736 : ¬(Countable (sp68)) :=
  propLogic27 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact737 : FirstCountableTopology (sp68) :=
  propLogic72 _ _ _ fact495 Shared03.fact1129 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact738 : ¬(SecondCountableTopology (sp68)) :=
  propLogic27 _ _ _ fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact739 : ¬(BaireSpace (sp68)) :=
  propLogic31 _ _ _ Shared03.fact1121 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact740 : T0Space (sp68) :=
  propLogic72 _ _ _ fact503 Shared03.fact1115 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact741 : TopologyByExample.TDSpace (sp69) :=
  propLogic72 _ _ _ fact462 Shared03.fact626 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact742 : ¬(T1Space (sp69)) :=
  propLogic31 _ _ _ Shared03.fact629 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact743 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic31 _ _ _ Shared02.fact1072 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact744 : ¬(T2Space (sp69)) :=
  propLogic31 _ _ _ Shared02.fact1088 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact745 : ¬(TopologyByExample.DSpace (sp69)) :=
  propLogic31 _ _ _ Shared03.fact190 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact746 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic31 _ _ _ Shared03.fact623 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact747 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic31 _ _ _ Shared03.fact624 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact748 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic27 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact749 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic27 _ _ _ fact463 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact750 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic27 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact751 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic27 _ _ _ fact475 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact752 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic27 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact753 : ¬(CompactSpace (sp69)) :=
  propLogic27 _ _ _ fact481 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact754 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic27 _ _ _ fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact755 : ¬(PrespectralSpace (sp69)) :=
  propLogic27 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact756 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic72 _ _ _ fact731 Shared02.fact1376 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact757 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic27 _ _ _ fact486 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact758 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic27 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact759 : ¬(Finite (sp69)) :=
  propLogic27 _ _ _ fact489 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact760 : ¬(Countable (sp69)) :=
  propLogic27 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact761 : FirstCountableTopology (sp69) :=
  propLogic72 _ _ _ fact495 Shared03.fact614 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact762 : ¬(SecondCountableTopology (sp69)) :=
  propLogic27 _ _ _ fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact763 : ¬(BaireSpace (sp69)) :=
  propLogic31 _ _ _ Shared03.fact599 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact764 : T0Space (sp69) :=
  propLogic72 _ _ _ fact503 Shared03.fact230 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact765 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic28 _ _ _ Shared03.fact749 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact766 : ¬(T1Space (sp56)) :=
  propLogic28 _ _ _ Shared03.fact751 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact767 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic28 _ _ _ Shared03.fact743 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact768 : ¬(T2Space (sp56)) :=
  propLogic28 _ _ _ Shared03.fact753 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact769 : TopologyByExample.DSpace (sp56) :=
  propLogic30 _ _ _ fact533 Shared03.fact736 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact770 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic28 _ _ _ Shared03.fact754 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact771 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic28 _ _ _ Shared03.fact748 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact772 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic26 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact773 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic26 _ _ _ fact463 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact774 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic26 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact775 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic26 _ _ _ fact475 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact776 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic26 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact777 : ¬(CompactSpace (sp56)) :=
  propLogic26 _ _ _ fact481 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact778 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic26 _ _ _ fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact779 : ¬(PrespectralSpace (sp56)) :=
  propLogic26 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact780 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic30 _ _ _ fact731 Shared03.fact727 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact781 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic26 _ _ _ fact486 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact782 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic26 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact783 : ¬(Finite (sp56)) :=
  propLogic26 _ _ _ fact489 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact784 : ¬(Countable (sp56)) :=
  propLogic26 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact785 : FirstCountableTopology (sp56) :=
  propLogic30 _ _ _ fact495 Shared03.fact741 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact786 : ¬(SecondCountableTopology (sp56)) :=
  propLogic26 _ _ _ fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact787 : ¬(BaireSpace (sp56)) :=
  propLogic28 _ _ _ Shared03.fact723 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact788 : T0Space (sp56) :=
  propLogic30 _ _ _ fact503 Shared03.fact750 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact789 : TopologyByExample.TDSpace (sp59) :=
  propLogic72 _ _ _ fact462 Shared01.fact564 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact790 : ¬(T1Space (sp59)) :=
  propLogic31 _ _ _ Shared01.fact566 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact791 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic31 _ _ _ Shared01.fact559 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact792 : ¬(T2Space (sp59)) :=
  propLogic31 _ _ _ Shared01.fact567 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact793 : TopologyByExample.DSpace (sp59) :=
  propLogic72 _ _ _ fact533 Shared01.fact556 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact794 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic31 _ _ _ Shared01.fact568 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact795 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic31 _ _ _ Shared01.fact563 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact796 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic27 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact797 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic27 _ _ _ fact463 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact798 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic27 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact799 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic27 _ _ _ fact475 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact800 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic27 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact801 : ¬(CompactSpace (sp59)) :=
  propLogic27 _ _ _ fact481 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact802 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic27 _ _ _ fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact803 : ¬(PrespectralSpace (sp59)) :=
  propLogic27 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact804 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic72 _ _ _ fact731 Shared01.fact552 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact805 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic27 _ _ _ fact486 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact806 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic27 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact807 : ¬(Finite (sp59)) :=
  propLogic27 _ _ _ fact489 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact808 : ¬(Countable (sp59)) :=
  propLogic27 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact809 : FirstCountableTopology (sp59) :=
  propLogic72 _ _ _ fact495 Shared01.fact558 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact810 : ¬(SecondCountableTopology (sp59)) :=
  propLogic27 _ _ _ fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact811 : ¬(BaireSpace (sp59)) :=
  propLogic31 _ _ _ Shared01.fact550 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact812 : T0Space (sp59) :=
  propLogic72 _ _ _ fact503 Shared01.fact565 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact813 : TopologyByExample.TDSpace (sp73) :=
  propLogic73 _ _ _ fact462 Shared03.fact582 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact814 : T1Space (sp73) :=
  propLogic73 _ _ _ fact461 Shared03.fact541 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact815 : ¬(TopologyByExample.KCSpace (sp73)) :=
  propLogic16 _ _ _ Shared03.fact742 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact816 : ¬(T2Space (sp73)) :=
  propLogic16 _ _ _ Shared03.fact752 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact817 : TopologyByExample.DSpace (sp73) :=
  propLogic73 _ _ _ fact533 Shared03.fact555 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact818 : ¬(TopologyByExample.WellFilteredSpace (sp73)) :=
  propLogic16 _ _ _ Shared03.fact578 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact819 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  propLogic16 _ _ _ Shared03.fact579 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact820 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic16 _ _ _ Shared03.fact718 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact821 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  propLogic16 _ _ _ Shared03.fact745 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact822 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic16 _ _ _ Shared03.fact721 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact823 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic16 _ _ _ Shared03.fact720 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact824 : ¬(TopologyByExample.CoreCompactSpace (sp73)) :=
  propLogic21 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact825 : ¬(CompactSpace (sp73)) :=
  propLogic21 _ _ _ fact481 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact826 : ¬(LocallyCompactSpace (sp73)) :=
  propLogic21 _ _ _ fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact827 : ¬(PrespectralSpace (sp73)) :=
  propLogic21 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact828 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic73 _ _ _ fact731 Shared01.fact332 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact829 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic21 _ _ _ fact486 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact830 : ¬(ZeroDimensionalSpace (sp73)) :=
  propLogic16 _ _ _ Shared03.fact756 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact831 : ¬(Finite (sp73)) :=
  propLogic16 _ _ _ Shared03.fact739 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact832 : ¬(Countable (sp73)) :=
  propLogic21 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact833 : FirstCountableTopology (sp73) :=
  propLogic73 _ _ _ fact495 Shared03.fact563 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact834 : ¬(SecondCountableTopology (sp73)) :=
  propLogic21 _ _ _ fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact835 : ¬(BaireSpace (sp73)) :=
  propLogic16 _ _ _ Shared03.fact544 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact836 : T0Space (sp73) :=
  propLogic73 _ _ _ fact503 Shared03.fact586 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact837 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic18 _ _ fact716 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition838 : Nonempty (sp68) := by
  have h1721 : Nonempty TopologyByExample.HalfDisc := condition542
  let : Nonempty TopologyByExample.HalfDisc := h1721
  have h1720 : Nonempty (sp68) := inferInstance
  exact h1720
private theorem fact839 : ¬(T1Space (sp48)) :=
  have _h1722 : Nonempty (sp68) := condition838
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact840 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h1725 : Nonempty (sp68) := condition838
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact841 : ¬(T2Space (sp48)) :=
  have _h1728 : Nonempty (sp68) := condition838
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact842 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic18 _ _ fact720 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact843 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic18 _ _ fact721 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact844 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic18 _ _ fact722 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact845 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic18 _ _ fact723 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact846 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic18 _ _ fact724 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact847 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic18 _ _ fact725 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact848 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic18 _ _ fact726 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact849 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic18 _ _ fact727 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact850 : CompactSpace (sp48) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact851 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic18 _ _ fact729 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact852 : ¬(PrespectralSpace (sp48)) :=
  propLogic18 _ _ fact730 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact853 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic6 _ _ fact732 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact854 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic18 _ _ fact733 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact855 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h1757 : Nonempty (sp68) := condition838
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact856 : ¬(Finite (sp48)) :=
  propLogic18 _ _ fact735 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact857 : ¬(Countable (sp48)) :=
  propLogic18 _ _ fact736 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact858 : FirstCountableTopology (sp48) :=
  propLogic6 _ _ fact737 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact859 : ¬(SecondCountableTopology (sp48)) :=
  propLogic18 _ _ fact738 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact860 : ¬(BaireSpace (sp48)) :=
  propLogic18 _ _ fact739 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact861 : T0Space (sp48) :=
  propLogic6 _ _ fact740 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact862 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic18 _ _ fact765 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition863 : Nonempty (sp56) := by
  have h1775 : Nonempty TopologyByExample.HalfDisc := condition542
  let : Nonempty TopologyByExample.HalfDisc := h1775
  have h1774 : Nonempty (sp56) := inferInstance
  exact h1774
private theorem fact864 : ¬(T1Space (sp33)) :=
  have _h1776 : Nonempty (sp56) := condition863
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact865 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h1779 : Nonempty (sp56) := condition863
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact866 : ¬(T2Space (sp33)) :=
  have _h1782 : Nonempty (sp56) := condition863
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact867 : TopologyByExample.DSpace (sp33) :=
  propLogic6 _ _ fact769 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact868 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic18 _ _ fact770 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact869 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic18 _ _ fact771 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact870 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic18 _ _ fact772 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact871 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic18 _ _ fact773 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact872 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic18 _ _ fact774 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact873 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic18 _ _ fact775 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact874 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic18 _ _ fact776 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact875 : CompactSpace (sp33) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact876 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic18 _ _ fact778 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact877 : ¬(PrespectralSpace (sp33)) :=
  propLogic18 _ _ fact779 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact878 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic6 _ _ fact780 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact879 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic18 _ _ fact781 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact880 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h1811 : Nonempty (sp56) := condition863
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact881 : ¬(Finite (sp33)) :=
  propLogic18 _ _ fact783 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact882 : ¬(Countable (sp33)) :=
  propLogic18 _ _ fact784 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact883 : FirstCountableTopology (sp33) :=
  propLogic6 _ _ fact785 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact884 : ¬(SecondCountableTopology (sp33)) :=
  propLogic18 _ _ fact786 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact885 : ¬(BaireSpace (sp33)) :=
  propLogic18 _ _ fact787 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact886 : T0Space (sp33) :=
  propLogic6 _ _ fact788 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact887 : TopologyByExample.TDSpace (sp60) :=
  propLogic6 _ _ fact813 («conditional_rule.open-extension-t-d» (X := (sp73)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition888 : Nonempty (sp73) := by
  have h1829 : Nonempty TopologyByExample.HalfDisc := condition542
  let : Nonempty TopologyByExample.HalfDisc := h1829
  have h1828 : Nonempty (sp73) := inferInstance
  exact h1828
private theorem fact889 : ¬(T1Space (sp60)) :=
  have _h1830 : Nonempty (sp73) := condition888
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp73)))
private theorem fact890 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1833 : Nonempty (sp73) := condition888
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp73)))
private theorem fact891 : ¬(T2Space (sp60)) :=
  have _h1836 : Nonempty (sp73) := condition888
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp73)))
private theorem fact892 : TopologyByExample.DSpace (sp60) :=
  propLogic6 _ _ fact817 («conditional_rule.open-extension-d-space» (X := (sp73)))
private theorem fact893 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic18 _ _ fact818 («conditional_rule.open-extension-well-filtered» (X := (sp73)))
private theorem fact894 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic18 _ _ fact819 («conditional_rule.open-extension-sober» (X := (sp73)))
private theorem fact895 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic18 _ _ fact820 («conditional_rule.open-extension-alexandrov» (X := (sp73)))
private theorem fact896 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic18 _ _ fact821 («conditional_rule.open-extension-scott» (X := (sp73)))
private theorem fact897 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic18 _ _ fact822 («conditional_rule.open-extension-b-space» (X := (sp73)))
private theorem fact898 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic18 _ _ fact823 («conditional_rule.open-extension-c-space» (X := (sp73)))
private theorem fact899 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic18 _ _ fact824 («conditional_rule.open-extension-core-compact» (X := (sp73)))
private theorem fact900 : CompactSpace (sp60) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp73)))
private theorem fact901 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic18 _ _ fact826 («conditional_rule.open-extension-locally-compact» (X := (sp73)))
private theorem fact902 : ¬(PrespectralSpace (sp60)) :=
  propLogic18 _ _ fact827 («conditional_rule.open-extension-compact-open-basis» (X := (sp73)))
private theorem fact903 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic6 _ _ fact828 («conditional_rule.open-extension-coherent» (X := (sp73)))
private theorem fact904 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic18 _ _ fact829 («conditional_rule.open-extension-noetherian» (X := (sp73)))
private theorem fact905 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h1865 : Nonempty (sp73) := condition888
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact906 : ¬(Finite (sp60)) :=
  propLogic18 _ _ fact831 («conditional_rule.open-extension-finite» (X := (sp73)))
private theorem fact907 : ¬(Countable (sp60)) :=
  propLogic18 _ _ fact832 («conditional_rule.open-extension-countable» (X := (sp73)))
private theorem fact908 : FirstCountableTopology (sp60) :=
  propLogic6 _ _ fact833 («conditional_rule.open-extension-first-countable» (X := (sp73)))
private theorem fact909 : ¬(SecondCountableTopology (sp60)) :=
  propLogic18 _ _ fact834 («conditional_rule.open-extension-second-countable» (X := (sp73)))
private theorem fact910 : ¬(BaireSpace (sp60)) :=
  propLogic18 _ _ fact835 («conditional_rule.open-extension-baire» (X := (sp73)))
private theorem fact911 : T0Space (sp60) :=
  propLogic6 _ _ fact836 («conditional_rule.open-extension-t0» (X := (sp73)))
private theorem fact912 : T2Space TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact913 : T1Space TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact912 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact914 : TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact913 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact915 : TopologyByExample.TDSpace (sp57) :=
  propLogic29 _ _ _ fact914 Shared03.fact673 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition916 : Nonempty TopologyByExample.GillmanJerisonLambda := by
  have h1886 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  exact h1886
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition917 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1888 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1888
private theorem fact918 : ¬(T1Space (sp57)) :=
  have _h1887 : Nonempty TopologyByExample.GillmanJerisonLambda := condition916
  have _h1889 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic31 _ _ _ Shared02.fact402 («conditional_rule.product-t1» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact919 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h1892 : Nonempty TopologyByExample.GillmanJerisonLambda := condition916
  have _h1893 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic92 _ _ _ Shared02.fact396 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact920 : ¬(T2Space (sp57)) :=
  have _h1896 : Nonempty TopologyByExample.GillmanJerisonLambda := condition916
  have _h1897 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic31 _ _ _ Shared02.fact403 («conditional_rule.product-t2» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact921 : TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact913 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact922 : TopologyByExample.DSpace (sp57) :=
  propLogic29 _ _ _ fact921 Shared03.fact642 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact923 : TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact912 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact924 : TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic4 _ _ fact923 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact925 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic29 _ _ _ fact924 Shared03.fact644 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact926 : TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact912 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact927 : TopologyByExample.SoberSpace (sp57) :=
  propLogic29 _ _ _ fact926 Shared03.fact643 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact928 : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
private theorem fact929 : ¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact928 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact930 : ¬(AlexandrovDiscrete (sp57)) :=
  have _h1916 : Nonempty TopologyByExample.GillmanJerisonLambda := condition916
  have _h1917 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic27 _ _ _ fact929 («conditional_rule.product-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact931 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic7 _ _ _ fact914 fact929 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact932 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  have _h1922 : Nonempty TopologyByExample.GillmanJerisonLambda := condition916
  have _h1923 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic32 _ _ _ _ _ fact931 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact933 : ¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic7 _ _ _ fact914 fact929 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact934 : ¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact933 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact935 : ¬(TopologyByExample.BSpace (sp57)) :=
  have _h1930 : Nonempty TopologyByExample.GillmanJerisonLambda := condition916
  have _h1931 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic27 _ _ _ fact934 («conditional_rule.product-b-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact936 : ¬(TopologyByExample.CSpace (sp57)) :=
  have _h1934 : Nonempty TopologyByExample.GillmanJerisonLambda := condition916
  have _h1935 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic27 _ _ _ fact933 («conditional_rule.product-c-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact937 : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact938 : TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact937 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact939 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic29 _ _ _ fact938 Shared03.fact656 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact940 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
private theorem fact941 : ¬(CountablyCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact940 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact942 : ¬(CompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact941 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact943 : ¬(CompactSpace (sp57)) :=
  have _h1946 : Nonempty TopologyByExample.GillmanJerisonLambda := condition916
  have _h1947 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic27 _ _ _ fact942 («conditional_rule.product-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact944 : LocallyCompactSpace (sp57) :=
  propLogic29 _ _ _ fact937 Shared03.fact640 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact945 : PreconnectedSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact946 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
private theorem fact947 : ¬(IndiscreteTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact946 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact948 : ¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic33 _ _ _ fact945 fact947 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact949 : ¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ _ fact923 fact948 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact950 : ¬(PrespectralSpace (sp57)) :=
  have _h1958 : Nonempty TopologyByExample.GillmanJerisonLambda := condition916
  have _h1959 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic27 _ _ _ fact949 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact951 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  have _h1962 : Nonempty TopologyByExample.GillmanJerisonLambda := condition916
  have _h1963 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic56 _ _ _ _ _ Shared03.fact649 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact952 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact942 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact953 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  have _h1968 : Nonempty TopologyByExample.GillmanJerisonLambda := condition916
  have _h1969 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic27 _ _ _ fact952 («conditional_rule.product-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact954 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h1972 : Nonempty TopologyByExample.GillmanJerisonLambda := condition916
  have _h1973 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic27 _ _ _ fact948 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact955 : ¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact928 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact956 : ¬(Finite TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact955 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact957 : ¬(Finite (sp57)) :=
  have _h1980 : Nonempty TopologyByExample.GillmanJerisonLambda := condition916
  have _h1981 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic27 _ _ _ fact956 («conditional_rule.product-finite» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact958 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_totallyPathDisconnectedSpace
private theorem fact959 : ¬(Countable TopologyByExample.GillmanJerisonLambda) :=
  propLogic44 _ _ _ fact913 fact958 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact960 : ¬(Countable (sp57)) :=
  have _h1986 : Nonempty TopologyByExample.GillmanJerisonLambda := condition916
  have _h1987 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic27 _ _ _ fact959 («conditional_rule.product-countable» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact961 : ¬(FirstCountableTopology (sp57)) :=
  have _h1990 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic10 _ _ fact928 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact962 : ¬(SecondCountableTopology (sp57)) :=
  have _h1993 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic10 _ _ fact955 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact963 : WeaklyLocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic4 _ _ fact937 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact964 : RegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic29 _ _ _ fact912 fact963 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact965 : BaireSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic29 _ _ _ fact964 fact963 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact966 : BaireSpace (sp57) :=
  have _h2002 : Nonempty TopologyByExample.GillmanJerisonLambda := condition916
  have _h2003 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic55 _ _ _ _ _ _ _ fact965 Shared03.fact640 Shared03.fact644 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact967 : T0Space TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact913 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact968 : T0Space (sp57) :=
  propLogic29 _ _ _ fact967 Shared03.fact672 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact969 : TopologyByExample.TDSpace (sp64) :=
  propLogic13 _ _ fact914 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact970 : ¬(T1Space (sp64)) :=
  have _h2012 : Nonempty TopologyByExample.GillmanJerisonLambda := condition916
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact971 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h2015 : Nonempty TopologyByExample.GillmanJerisonLambda := condition916
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact972 : ¬(T2Space (sp64)) :=
  have _h2018 : Nonempty TopologyByExample.GillmanJerisonLambda := condition916
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact973 : TopologyByExample.DSpace (sp64) :=
  propLogic13 _ _ fact921 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact974 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic13 _ _ fact924 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact975 : TopologyByExample.SoberSpace (sp64) :=
  propLogic13 _ _ fact926 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact976 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic10 _ _ fact929 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact977 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic115 _ _ _ fact931 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact978 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic11 _ _ fact934 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact979 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic11 _ _ fact933 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact980 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic13 _ _ fact938 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact981 : ¬(CompactSpace (sp64)) :=
  propLogic11 _ _ fact942 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact982 : LocallyCompactSpace (sp64) :=
  propLogic13 _ _ fact937 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact983 : ¬(PrespectralSpace (sp64)) :=
  propLogic11 _ _ fact949 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact984 : TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact923 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact985 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic13 _ _ fact984 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact986 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic11 _ _ fact952 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact987 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h2049 : Nonempty TopologyByExample.GillmanJerisonLambda := condition916
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact988 : ¬(Finite (sp64)) :=
  propLogic11 _ _ fact956 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact989 : ¬(Countable (sp64)) :=
  propLogic11 _ _ fact959 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact990 : ¬(FirstCountableTopology (sp64)) :=
  propLogic11 _ _ fact928 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact991 : ¬(SecondCountableTopology (sp64)) :=
  propLogic11 _ _ fact955 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact992 : BaireSpace (sp64) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact993 : T0Space (sp64) :=
  propLogic13 _ _ fact967 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact994 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic18 _ _ fact245 («conditional_rule.closed-extension-t-d» (X := (sp15)))
private theorem fact995 : ¬(T1Space (sp3)) :=
  have _h2066 : Nonempty (sp15) := condition321
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp15)))
private theorem fact996 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h2069 : Nonempty (sp15) := condition321
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp15)))
private theorem fact997 : ¬(T2Space (sp3)) :=
  have _h2072 : Nonempty (sp15) := condition321
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp15)))
private theorem fact998 : TopologyByExample.DSpace (sp3) :=
  propLogic6 _ _ fact249 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact999 : TopologyByExample.WellFilteredSpace (sp3) :=
  propLogic6 _ _ fact250 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1000 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic18 _ _ fact251 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1001 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic17 _ _ fact252 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1002 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic24 _ _ _ fact253 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1003 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic18 _ _ fact254 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1004 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic18 _ _ fact255 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1005 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic18 _ _ fact256 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1006 : ¬(CompactSpace (sp3)) :=
  propLogic18 _ _ fact257 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1007 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic18 _ _ fact258 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1008 : ¬(PrespectralSpace (sp3)) :=
  propLogic18 _ _ fact259 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1009 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic18 _ _ fact260 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1010 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic18 _ _ fact261 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1011 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h2101 : Nonempty (sp15) := condition321
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact1012 : ¬(Finite (sp3)) :=
  propLogic18 _ _ fact263 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1013 : Countable (sp3) :=
  propLogic6 _ _ fact264 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1014 : ¬(FirstCountableTopology (sp3)) :=
  propLogic18 _ _ fact265 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1015 : ¬(SecondCountableTopology (sp3)) :=
  propLogic18 _ _ fact266 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1016 : BaireSpace (sp3) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1017 : T0Space (sp3) :=
  propLogic6 _ _ fact268 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1018 : TopologyByExample.TDSpace (sp22) :=
  propLogic6 _ _ fact269 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact1019 : ¬(T1Space (sp22)) :=
  have _h2118 : Nonempty (sp50) := condition346
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1020 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2121 : Nonempty (sp50) := condition346
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1021 : ¬(T2Space (sp22)) :=
  have _h2124 : Nonempty (sp50) := condition346
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1022 : TopologyByExample.DSpace (sp22) :=
  propLogic6 _ _ fact273 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1023 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic6 _ _ fact274 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1024 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic18 _ _ fact275 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1025 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic17 _ _ fact276 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1026 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic24 _ _ _ fact277 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1027 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic18 _ _ fact278 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1028 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic18 _ _ fact279 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1029 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic18 _ _ fact280 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1030 : ¬(CompactSpace (sp22)) :=
  propLogic18 _ _ fact281 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1031 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic18 _ _ fact282 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1032 : ¬(PrespectralSpace (sp22)) :=
  propLogic18 _ _ fact283 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1033 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic18 _ _ fact284 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1034 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic18 _ _ fact285 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1035 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2153 : Nonempty (sp50) := condition346
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1036 : ¬(Finite (sp22)) :=
  propLogic18 _ _ fact287 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1037 : Countable (sp22) :=
  propLogic6 _ _ fact288 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1038 : ¬(FirstCountableTopology (sp22)) :=
  propLogic18 _ _ fact289 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1039 : ¬(SecondCountableTopology (sp22)) :=
  propLogic18 _ _ fact290 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1040 : BaireSpace (sp22) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1041 : T0Space (sp22) :=
  propLogic6 _ _ fact292 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1042 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic11 _ _ fact317 («conditional_rule.closed-extension-t-d» (X := (sp5)))
private theorem fact1043 : ¬(T1Space (sp0)) :=
  propLogic1 _ _ fact1042 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1044 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic11 _ _ fact336 («conditional_rule.closed-extension-coherent» (X := (sp5)))
private theorem fact1045 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic1 _ _ fact1044 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1046 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp5)))
private theorem fact1047 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  have _h2180 : Nonempty (sp15) := condition321
  propLogic14 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp15)))
private theorem fact1048 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic10 _ _ fact1047 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp5)))
private theorem fact1049 : ¬(T2Space (sp0)) :=
  propLogic50 _ _ _ fact1046 fact1048 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1050 : TopologyByExample.DSpace (sp0) :=
  propLogic13 _ _ fact325 («conditional_rule.closed-extension-d-space» (X := (sp5)))
private theorem fact1051 : TopologyByExample.WellFilteredSpace (sp0) :=
  propLogic13 _ _ fact326 («conditional_rule.closed-extension-well-filtered» (X := (sp5)))
private theorem fact1052 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic11 _ _ fact327 («conditional_rule.closed-extension-sober» (X := (sp5)))
private theorem fact1053 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic10 _ _ fact328 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp5)))
private theorem fact1054 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic115 _ _ _ fact329 («conditional_rule.closed-extension-scott» (X := (sp5)))
private theorem fact1055 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic11 _ _ fact330 («conditional_rule.closed-extension-b-space» (X := (sp5)))
private theorem fact1056 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic11 _ _ fact331 («conditional_rule.closed-extension-c-space» (X := (sp5)))
private theorem fact1057 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic11 _ _ fact332 («conditional_rule.closed-extension-core-compact» (X := (sp5)))
private theorem fact1058 : CompactSpace (sp0) :=
  propLogic13 _ _ fact333 («conditional_rule.closed-extension-compact» (X := (sp5)))
private theorem fact1059 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic11 _ _ fact334 («conditional_rule.closed-extension-locally-compact» (X := (sp5)))
private theorem fact1060 : ¬(PrespectralSpace (sp0)) :=
  propLogic11 _ _ fact335 («conditional_rule.closed-extension-compact-open-basis» (X := (sp5)))
private theorem fact1061 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic11 _ _ fact337 («conditional_rule.closed-extension-noetherian» (X := (sp5)))
private theorem fact1062 : LocallyPathConnectedSpace (sp0) :=
  propLogic12 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp5)))
private theorem fact1063 : LocallyConnectedSpace (sp0) :=
  propLogic5 _ _ fact1062 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp0)))
private theorem fact1064 : CountablyCompactSpace (sp5) :=
  propLogic12 _ («conditional_rule.open-extension-countably-compact» (X := (sp15)))
private theorem fact1065 : CountablyCompactSpace (sp0) :=
  propLogic13 _ _ fact1064 («conditional_rule.closed-extension-countably-compact» (X := (sp5)))
private theorem fact1066 : ¬(FirstCountableTopology (sp0)) :=
  propLogic11 _ _ fact341 («conditional_rule.closed-extension-first-countable» (X := (sp5)))
private theorem fact1067 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic33 _ _ _ fact1065 fact1066 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp0)))
private theorem fact1068 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic33 _ _ _ fact1063 fact1067 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp0)))
private theorem fact1069 : ¬(Finite (sp0)) :=
  propLogic11 _ _ fact339 («conditional_rule.closed-extension-finite» (X := (sp5)))
private theorem fact1070 : Countable (sp0) :=
  propLogic13 _ _ fact340 («conditional_rule.closed-extension-countable» (X := (sp5)))
private theorem fact1071 : ¬(SecondCountableTopology (sp0)) :=
  propLogic11 _ _ fact342 («conditional_rule.closed-extension-second-countable» (X := (sp5)))
private theorem fact1072 : BaireSpace (sp0) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp5)))
private theorem fact1073 : T0Space (sp0) :=
  propLogic13 _ _ fact344 («conditional_rule.closed-extension-t0» (X := (sp5)))
private theorem fact1074 : TopologyByExample.TDSpace (sp8) :=
  propLogic13 _ _ fact345 («conditional_rule.closed-extension-t-d» (X := (sp26)))
private theorem fact1075 : Countable (sp8) :=
  propLogic13 _ _ fact365 («conditional_rule.closed-extension-countable» (X := (sp26)))
private theorem fact1076 : TopologyByExample.UltraconnectedSpace (sp26) :=
  propLogic12 _ («conditional_rule.open-extension-ultraconnected» (X := (sp50)))
private theorem fact1077 : TopologyByExample.UltraconnectedSpace (sp8) :=
  propLogic13 _ _ fact1076 («conditional_rule.closed-extension-ultraconnected» (X := (sp26)))
private theorem fact1078 : NormalSpace (sp8) :=
  propLogic5 _ _ fact1077 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp8)))
private theorem fact1079 : CountablyCompactSpace (sp26) :=
  propLogic12 _ («conditional_rule.open-extension-countably-compact» (X := (sp50)))
private theorem fact1080 : CountablyCompactSpace (sp8) :=
  propLogic13 _ _ fact1079 («conditional_rule.closed-extension-countably-compact» (X := (sp26)))
private theorem fact1081 : ¬(FirstCountableTopology (sp8)) :=
  propLogic11 _ _ fact366 («conditional_rule.closed-extension-first-countable» (X := (sp26)))
private theorem fact1082 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic33 _ _ _ fact1080 fact1081 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp8)))
private theorem fact1083 : ¬(T1Space (sp8)) :=
  propLogic67 _ _ _ _ fact1075 fact1078 fact1082 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp8)))
private theorem fact1084 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic11 _ _ fact361 («conditional_rule.closed-extension-coherent» (X := (sp26)))
private theorem fact1085 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic1 _ _ fact1084 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp8)))
private theorem fact1086 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp26)))
private theorem fact1087 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp26)) :=
  have _h2261 : Nonempty (sp50) := condition346
  propLogic14 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp50)))
private theorem fact1088 : ¬(TopologyByExample.ArcConnectedSpace (sp8)) :=
  propLogic10 _ _ fact1087 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp26)))
private theorem fact1089 : ¬(T2Space (sp8)) :=
  propLogic50 _ _ _ fact1086 fact1088 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp8)))
private theorem fact1090 : TopologyByExample.DSpace (sp8) :=
  propLogic13 _ _ fact350 («conditional_rule.closed-extension-d-space» (X := (sp26)))
private theorem fact1091 : TopologyByExample.WellFilteredSpace (sp8) :=
  propLogic13 _ _ fact351 («conditional_rule.closed-extension-well-filtered» (X := (sp26)))
private theorem fact1092 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic11 _ _ fact352 («conditional_rule.closed-extension-sober» (X := (sp26)))
private theorem fact1093 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic10 _ _ fact353 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp26)))
private theorem fact1094 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic115 _ _ _ fact354 («conditional_rule.closed-extension-scott» (X := (sp26)))
private theorem fact1095 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic11 _ _ fact355 («conditional_rule.closed-extension-b-space» (X := (sp26)))
private theorem fact1096 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic11 _ _ fact356 («conditional_rule.closed-extension-c-space» (X := (sp26)))
private theorem fact1097 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic11 _ _ fact357 («conditional_rule.closed-extension-core-compact» (X := (sp26)))
private theorem fact1098 : CompactSpace (sp8) :=
  propLogic13 _ _ fact358 («conditional_rule.closed-extension-compact» (X := (sp26)))
private theorem fact1099 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic11 _ _ fact359 («conditional_rule.closed-extension-locally-compact» (X := (sp26)))
private theorem fact1100 : ¬(PrespectralSpace (sp8)) :=
  propLogic11 _ _ fact360 («conditional_rule.closed-extension-compact-open-basis» (X := (sp26)))
private theorem fact1101 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic11 _ _ fact362 («conditional_rule.closed-extension-noetherian» (X := (sp26)))
private theorem fact1102 : LocallyPathConnectedSpace (sp8) :=
  propLogic12 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp26)))
private theorem fact1103 : LocallyConnectedSpace (sp8) :=
  propLogic5 _ _ fact1102 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp8)))
private theorem fact1104 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic33 _ _ _ fact1103 fact1082 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp8)))
private theorem fact1105 : ¬(Finite (sp8)) :=
  propLogic11 _ _ fact364 («conditional_rule.closed-extension-finite» (X := (sp26)))
private theorem fact1106 : ¬(SecondCountableTopology (sp8)) :=
  propLogic11 _ _ fact367 («conditional_rule.closed-extension-second-countable» (X := (sp26)))
private theorem fact1107 : BaireSpace (sp8) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp26)))
private theorem fact1108 : T0Space (sp8) :=
  propLogic13 _ _ fact369 («conditional_rule.closed-extension-t0» (X := (sp26)))
private theorem fact1109 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic18 _ _ fact370 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1110 : ¬(T1Space (sp17)) :=
  have _h2306 : Nonempty (sp44) := condition419
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact1111 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2309 : Nonempty (sp44) := condition419
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact1112 : ¬(T2Space (sp17)) :=
  have _h2312 : Nonempty (sp44) := condition419
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact1113 : TopologyByExample.DSpace (sp17) :=
  propLogic6 _ _ fact374 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1114 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic6 _ _ fact375 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1115 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic18 _ _ fact376 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1116 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic17 _ _ fact377 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1117 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic24 _ _ _ fact378 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1118 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic18 _ _ fact379 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1119 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic18 _ _ fact380 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1120 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic18 _ _ fact381 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1121 : ¬(CompactSpace (sp17)) :=
  propLogic18 _ _ fact382 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1122 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic18 _ _ fact383 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1123 : ¬(PrespectralSpace (sp17)) :=
  propLogic18 _ _ fact384 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1124 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic6 _ _ fact385 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1125 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic18 _ _ fact386 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1126 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2341 : Nonempty (sp44) := condition419
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1127 : ¬(Finite (sp17)) :=
  propLogic18 _ _ fact388 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1128 : Countable (sp17) :=
  propLogic6 _ _ fact389 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1129 : ¬(FirstCountableTopology (sp17)) :=
  propLogic18 _ _ fact390 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1130 : ¬(SecondCountableTopology (sp17)) :=
  propLogic18 _ _ fact391 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1131 : BaireSpace (sp17) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1132 : T0Space (sp17) :=
  propLogic6 _ _ fact393 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1133 : TopologyByExample.TDSpace (sp53) :=
  propLogic13 _ _ Shared01.fact609 («conditional_rule.closed-extension-t-d» (X := (sp72)))
private theorem fact1134 : TopologyByExample.PathPreconnectedSpace (sp53) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp72)))
private theorem fact1135 : PreconnectedSpace (sp53) :=
  propLogic5 _ _ fact1134 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp53)))
private theorem fact1136 : TopologyByExample.HasIsolatedPoint (sp53) :=
  propLogic12 _ («conditional_rule.closed-extension-isolated-point» (X := (sp72)))
private theorem fact1137 : ¬(Finite (sp53)) :=
  propLogic11 _ _ Shared00.fact548 («conditional_rule.closed-extension-finite» (X := (sp72)))
private theorem fact1138 : ¬(Subsingleton (sp53)) :=
  propLogic1 _ _ fact1137 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp53)))
private theorem fact1139 : ¬(T1Space (sp53)) :=
  propLogic67 _ _ _ _ fact1135 fact1136 fact1138 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp53)))
private theorem fact1140 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp53)) :=
  propLogic1 _ _ fact1139 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp53)))
private theorem fact1141 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic3 _ _ fact1140 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp53)))
private theorem fact1142 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic11 _ _ Shared01.fact607 («conditional_rule.closed-extension-sober» (X := (sp72)))
private theorem fact1143 : ¬(T2Space (sp53)) :=
  propLogic1 _ _ fact1142 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp53)))
private theorem fact1144 : TopologyByExample.DSpace (sp53) :=
  propLogic13 _ _ Shared01.fact596 («conditional_rule.closed-extension-d-space» (X := (sp72)))
private theorem fact1145 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic13 _ _ Shared01.fact591 («conditional_rule.closed-extension-well-filtered» (X := (sp72)))
private theorem fact1146 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic10 _ _ Shared00.fact523 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp72)))
private theorem fact1147 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic115 _ _ _ Shared00.fact554 («conditional_rule.closed-extension-scott» (X := (sp72)))
private theorem fact1148 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic11 _ _ Shared00.fact527 («conditional_rule.closed-extension-b-space» (X := (sp72)))
private theorem fact1149 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic11 _ _ Shared00.fact526 («conditional_rule.closed-extension-c-space» (X := (sp72)))
private theorem fact1150 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic11 _ _ Shared01.fact593 («conditional_rule.closed-extension-core-compact» (X := (sp72)))
private theorem fact1151 : ¬(CompactSpace (sp53)) :=
  propLogic11 _ _ Shared01.fact577 («conditional_rule.closed-extension-compact» (X := (sp72)))
private theorem fact1152 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic11 _ _ Shared01.fact592 («conditional_rule.closed-extension-locally-compact» (X := (sp72)))
private theorem fact1153 : ¬(PrespectralSpace (sp53)) :=
  propLogic11 _ _ Shared00.fact540 («conditional_rule.closed-extension-compact-open-basis» (X := (sp72)))
private theorem fact1154 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic13 _ _ Shared00.fact539 («conditional_rule.closed-extension-coherent» (X := (sp72)))
private theorem fact1155 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic11 _ _ Shared00.fact552 («conditional_rule.closed-extension-noetherian» (X := (sp72)))
private theorem fact1156 : LocallyPathConnectedSpace (sp53) :=
  propLogic12 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp72)))
private theorem fact1157 : LocallyConnectedSpace (sp53) :=
  propLogic5 _ _ fact1156 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp53)))
private theorem fact1158 : TopologicalSpace.SeparableSpace (sp53) :=
  propLogic12 _ («conditional_rule.closed-extension-separable» (X := (sp72)))
private theorem fact1159 : ¬(SecondCountableTopology (sp53)) :=
  propLogic11 _ _ Shared01.fact605 («conditional_rule.closed-extension-second-countable» (X := (sp72)))
private theorem fact1160 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic109 _ _ _ _ fact1157 fact1158 fact1159 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (sp53)))
private theorem fact1161 : Countable (sp53) :=
  propLogic13 _ _ Shared01.fact571 («conditional_rule.closed-extension-countable» (X := (sp72)))
private theorem fact1162 : ¬(FirstCountableTopology (sp53)) :=
  propLogic11 _ _ Shared01.fact600 («conditional_rule.closed-extension-first-countable» (X := (sp72)))
private theorem fact1163 : BaireSpace (sp53) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp72)))
private theorem fact1164 : T0Space (sp53) :=
  propLogic13 _ _ Shared01.fact611 («conditional_rule.closed-extension-t0» (X := (sp72)))
private theorem fact1165 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic11 _ _ fact418 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact1166 : ¬(T1Space (sp7)) :=
  propLogic1 _ _ fact1165 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp7)))
private theorem fact1167 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic1 _ _ fact1166 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp7)))
private theorem fact1168 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic3 _ _ fact1167 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp7)))
private theorem fact1169 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact1170 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h2432 : Nonempty (sp44) := condition419
  propLogic14 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp44)))
private theorem fact1171 : ¬(TopologyByExample.ArcConnectedSpace (sp7)) :=
  propLogic10 _ _ fact1170 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact1172 : ¬(T2Space (sp7)) :=
  propLogic50 _ _ _ fact1169 fact1171 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp7)))
private theorem fact1173 : TopologyByExample.DSpace (sp7) :=
  propLogic13 _ _ fact423 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact1174 : TopologyByExample.WellFilteredSpace (sp7) :=
  propLogic13 _ _ fact424 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact1175 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic11 _ _ fact425 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact1176 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic10 _ _ fact426 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact1177 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic115 _ _ _ fact427 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact1178 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic11 _ _ fact428 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact1179 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic11 _ _ fact429 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact1180 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic11 _ _ fact430 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact1181 : CompactSpace (sp7) :=
  propLogic13 _ _ fact431 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact1182 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic11 _ _ fact432 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact1183 : ¬(PrespectralSpace (sp7)) :=
  propLogic11 _ _ fact433 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact1184 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic13 _ _ fact434 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact1185 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic11 _ _ fact435 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact1186 : LocallyPathConnectedSpace (sp7) :=
  propLogic12 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp21)))
private theorem fact1187 : LocallyConnectedSpace (sp7) :=
  propLogic5 _ _ fact1186 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp7)))
private theorem fact1188 : CountablyCompactSpace (sp21) :=
  propLogic12 _ («conditional_rule.open-extension-countably-compact» (X := (sp44)))
private theorem fact1189 : CountablyCompactSpace (sp7) :=
  propLogic13 _ _ fact1188 («conditional_rule.closed-extension-countably-compact» (X := (sp21)))
private theorem fact1190 : ¬(FirstCountableTopology (sp7)) :=
  propLogic11 _ _ fact439 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact1191 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic33 _ _ _ fact1189 fact1190 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp7)))
private theorem fact1192 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic33 _ _ _ fact1187 fact1191 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp7)))
private theorem fact1193 : ¬(Finite (sp7)) :=
  propLogic11 _ _ fact437 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact1194 : Countable (sp7) :=
  propLogic13 _ _ fact438 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact1195 : ¬(SecondCountableTopology (sp7)) :=
  propLogic11 _ _ fact440 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact1196 : BaireSpace (sp7) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact1197 : T0Space (sp7) :=
  propLogic13 _ _ fact442 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact1198 : TopologyByExample.TDSpace (sp29) :=
  propLogic13 _ _ Shared01.fact610 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact1199 : Countable (sp29) :=
  propLogic13 _ _ Shared01.fact595 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1200 : TopologyByExample.UltraconnectedSpace (sp55) :=
  propLogic12 _ («conditional_rule.open-extension-ultraconnected» (X := (sp72)))
private theorem fact1201 : TopologyByExample.UltraconnectedSpace (sp29) :=
  propLogic13 _ _ fact1200 («conditional_rule.closed-extension-ultraconnected» (X := (sp55)))
private theorem fact1202 : NormalSpace (sp29) :=
  propLogic5 _ _ fact1201 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp29)))
private theorem fact1203 : CountablyCompactSpace (sp55) :=
  propLogic12 _ («conditional_rule.open-extension-countably-compact» (X := (sp72)))
private theorem fact1204 : CountablyCompactSpace (sp29) :=
  propLogic13 _ _ fact1203 («conditional_rule.closed-extension-countably-compact» (X := (sp55)))
private theorem fact1205 : ¬(FirstCountableTopology (sp29)) :=
  propLogic11 _ _ Shared01.fact601 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1206 : ¬(PerfectlyNormalSpace (sp29)) :=
  propLogic33 _ _ _ fact1204 fact1205 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp29)))
private theorem fact1207 : ¬(T1Space (sp29)) :=
  propLogic67 _ _ _ _ fact1199 fact1202 fact1206 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp29)))
private theorem fact1208 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp29)) :=
  propLogic1 _ _ fact1207 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp29)))
private theorem fact1209 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic3 _ _ fact1208 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp29)))
private theorem fact1210 : TopologyByExample.PathPreconnectedSpace (sp29) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp55)))
private theorem fact1211 : TopologyByExample.PathPreconnectedSpace (sp55) :=
  propLogic12 _ («conditional_rule.open-extension-path-connected» (X := (sp72)))
private theorem fact1212 : ¬(Subsingleton (sp55)) :=
  propLogic1 _ _ fact162 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp55)))
private theorem fact1213 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp55)) :=
  propLogic42 _ _ _ fact1211 fact1212 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp55)))
private theorem fact1214 : ¬(TopologyByExample.ArcConnectedSpace (sp29)) :=
  propLogic10 _ _ fact1213 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp55)))
private theorem fact1215 : ¬(T2Space (sp29)) :=
  propLogic50 _ _ _ fact1210 fact1214 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp29)))
private theorem fact1216 : TopologyByExample.DSpace (sp29) :=
  propLogic13 _ _ Shared01.fact597 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1217 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic13 _ _ Shared01.fact614 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1218 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic11 _ _ Shared01.fact608 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1219 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic10 _ _ fact138 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1220 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic115 _ _ _ fact140 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1221 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic11 _ _ fact142 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1222 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic11 _ _ fact144 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1223 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic11 _ _ Shared01.fact594 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1224 : CompactSpace (sp29) :=
  propLogic13 _ _ fact130 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1225 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic11 _ _ Shared01.fact602 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1226 : ¬(PrespectralSpace (sp29)) :=
  propLogic11 _ _ fact149 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1227 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic13 _ _ fact151 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1228 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic11 _ _ fact153 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1229 : LocallyPathConnectedSpace (sp29) :=
  propLogic12 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp55)))
private theorem fact1230 : LocallyConnectedSpace (sp29) :=
  propLogic5 _ _ fact1229 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp29)))
private theorem fact1231 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic33 _ _ _ fact1230 fact1206 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp29)))
private theorem fact1232 : ¬(Finite (sp29)) :=
  propLogic11 _ _ fact162 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1233 : ¬(SecondCountableTopology (sp29)) :=
  propLogic11 _ _ Shared01.fact606 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1234 : BaireSpace (sp29) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1235 : T0Space (sp29) :=
  propLogic13 _ _ Shared01.fact612 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1236 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic18 _ _ fact443 («conditional_rule.closed-extension-t-d» (X := (sp36)))
private theorem fact1237 : ¬(T1Space (sp13)) :=
  have _h2565 : Nonempty (sp36) := condition616
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp36)))
private theorem fact1238 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2568 : Nonempty (sp36) := condition616
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp36)))
private theorem fact1239 : ¬(T2Space (sp13)) :=
  have _h2571 : Nonempty (sp36) := condition616
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp36)))
private theorem fact1240 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic18 _ _ fact447 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1241 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic18 _ _ fact448 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1242 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic18 _ _ fact449 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1243 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic17 _ _ fact456 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1244 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic24 _ _ _ fact464 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1245 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic18 _ _ fact472 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1246 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic18 _ _ fact476 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1247 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic18 _ _ fact479 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1248 : ¬(CompactSpace (sp13)) :=
  propLogic18 _ _ fact482 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1249 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic18 _ _ fact483 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1250 : ¬(PrespectralSpace (sp13)) :=
  propLogic18 _ _ fact484 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1251 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic18 _ _ fact485 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1252 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic18 _ _ fact487 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1253 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2600 : Nonempty (sp36) := condition616
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1254 : ¬(Finite (sp13)) :=
  propLogic18 _ _ fact490 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1255 : ¬(Countable (sp13)) :=
  propLogic18 _ _ fact494 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1256 : FirstCountableTopology (sp13) :=
  propLogic6 _ _ fact496 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1257 : ¬(SecondCountableTopology (sp13)) :=
  propLogic18 _ _ fact501 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1258 : BaireSpace (sp13) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1259 : T0Space (sp13) :=
  propLogic6 _ _ fact504 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1260 : TopologyByExample.TDSpace (sp32) :=
  propLogic30 _ _ _ fact462 Shared01.fact801 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1261 : ¬(T1Space (sp32)) :=
  propLogic28 _ _ _ Shared01.fact804 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1262 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact789 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1263 : ¬(T2Space (sp32)) :=
  propLogic28 _ _ _ Shared01.fact805 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1264 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact785 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1265 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact806 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1266 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact799 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1267 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic26 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1268 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic26 _ _ _ fact463 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1269 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic26 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1270 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic26 _ _ _ fact475 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1271 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic26 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1272 : ¬(CompactSpace (sp32)) :=
  propLogic26 _ _ _ fact481 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1273 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic26 _ _ _ fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1274 : ¬(PrespectralSpace (sp32)) :=
  propLogic26 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1275 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact773 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1276 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic26 _ _ _ fact486 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1277 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic26 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1278 : ¬(Finite (sp32)) :=
  propLogic26 _ _ _ fact489 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1279 : ¬(Countable (sp32)) :=
  propLogic26 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1280 : FirstCountableTopology (sp32) :=
  propLogic30 _ _ _ fact495 Shared01.fact788 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1281 : ¬(SecondCountableTopology (sp32)) :=
  propLogic26 _ _ _ fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1282 : BaireSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.baireSpace
private theorem fact1283 : BaireSpace (sp32) :=
  propLogic30 _ _ _ fact1282 Shared01.fact771 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1284 : T0Space (sp32) :=
  propLogic30 _ _ _ fact503 Shared01.fact802 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1285 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic18 _ _ fact529 («conditional_rule.closed-extension-t-d» (X := (sp16)))
private theorem fact1286 : ¬(T1Space (sp4)) :=
  have _h2665 : Nonempty (sp16) := condition667
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp16)))
private theorem fact1287 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h2668 : Nonempty (sp16) := condition667
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp16)))
private theorem fact1288 : ¬(T2Space (sp4)) :=
  have _h2671 : Nonempty (sp16) := condition667
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp16)))
private theorem fact1289 : TopologyByExample.DSpace (sp4) :=
  propLogic6 _ _ fact535 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1290 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic18 _ _ fact536 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1291 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic18 _ _ fact537 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1292 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic17 _ _ fact538 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1293 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic24 _ _ _ fact539 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1294 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic18 _ _ fact540 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1295 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic18 _ _ fact541 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1296 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic18 _ _ fact545 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1297 : ¬(CompactSpace (sp4)) :=
  propLogic18 _ _ fact547 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1298 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic18 _ _ fact549 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1299 : ¬(PrespectralSpace (sp4)) :=
  propLogic18 _ _ fact551 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1300 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic18 _ _ fact553 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1301 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic18 _ _ fact555 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1302 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2700 : Nonempty (sp16) := condition667
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact1303 : ¬(Finite (sp4)) :=
  propLogic18 _ _ fact557 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1304 : ¬(Countable (sp4)) :=
  propLogic18 _ _ fact559 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1305 : FirstCountableTopology (sp4) :=
  propLogic6 _ _ fact561 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1306 : ¬(SecondCountableTopology (sp4)) :=
  propLogic18 _ _ fact563 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1307 : BaireSpace (sp4) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1308 : T0Space (sp4) :=
  propLogic6 _ _ fact566 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1309 : TopologyByExample.TDSpace (sp23) :=
  propLogic6 _ _ fact591 («conditional_rule.closed-extension-t-d» (X := (sp52)))
private theorem fact1310 : ¬(T1Space (sp23)) :=
  have _h2717 : Nonempty (sp52) := condition692
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1311 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h2720 : Nonempty (sp52) := condition692
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1312 : ¬(T2Space (sp23)) :=
  have _h2723 : Nonempty (sp52) := condition692
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1313 : TopologyByExample.DSpace (sp23) :=
  propLogic6 _ _ fact595 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1314 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic18 _ _ fact596 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1315 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic18 _ _ fact597 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1316 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic17 _ _ fact598 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1317 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic24 _ _ _ fact599 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1318 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic18 _ _ fact600 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1319 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic18 _ _ fact601 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1320 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic18 _ _ fact602 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1321 : ¬(CompactSpace (sp23)) :=
  propLogic18 _ _ fact603 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1322 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic18 _ _ fact604 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1323 : ¬(PrespectralSpace (sp23)) :=
  propLogic18 _ _ fact605 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1324 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic18 _ _ fact606 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1325 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic18 _ _ fact607 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1326 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h2752 : Nonempty (sp52) := condition692
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1327 : ¬(Finite (sp23)) :=
  propLogic18 _ _ fact609 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1328 : ¬(Countable (sp23)) :=
  propLogic18 _ _ fact610 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1329 : FirstCountableTopology (sp23) :=
  propLogic6 _ _ fact611 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1330 : ¬(SecondCountableTopology (sp23)) :=
  propLogic18 _ _ fact612 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1331 : BaireSpace (sp23) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1332 : T0Space (sp23) :=
  propLogic6 _ _ fact614 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1333 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic16 _ _ _ Shared03.fact1060 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1334 : ¬(T1Space (sp43)) :=
  propLogic16 _ _ _ Shared03.fact1062 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1335 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic16 _ _ _ Shared03.fact1052 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1336 : ¬(T2Space (sp43)) :=
  propLogic16 _ _ _ Shared03.fact1063 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1337 : TopologyByExample.DSpace (sp43) :=
  propLogic73 _ _ _ fact533 Shared03.fact1047 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1338 : TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc :=
  propLogic4 _ _ fact465 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1339 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic73 _ _ _ fact1338 Shared03.fact1065 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1340 : TopologyByExample.SoberSpace (sp43) :=
  propLogic73 _ _ _ fact477 Shared03.fact1059 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1341 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic21 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1342 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic21 _ _ _ fact463 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1343 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic21 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1344 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic21 _ _ _ fact475 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1345 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic21 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1346 : ¬(CompactSpace (sp43)) :=
  propLogic21 _ _ _ fact481 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1347 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic21 _ _ _ fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1348 : ¬(PrespectralSpace (sp43)) :=
  propLogic21 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1349 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic16 _ _ _ Shared03.fact1042 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1350 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic21 _ _ _ fact486 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1351 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic21 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1352 : ¬(Finite (sp43)) :=
  propLogic21 _ _ _ fact489 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1353 : ¬(Countable (sp43)) :=
  propLogic21 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1354 : FirstCountableTopology (sp43) :=
  propLogic73 _ _ _ fact495 Shared03.fact1051 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1355 : ¬(SecondCountableTopology (sp43)) :=
  propLogic21 _ _ _ fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1356 : BaireSpace (sp43) :=
  propLogic73 _ _ _ fact1282 Shared03.fact1038 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1357 : T0Space (sp43) :=
  propLogic73 _ _ _ fact503 Shared03.fact1061 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1358 : TopologyByExample.TDSpace (sp62) :=
  propLogic29 _ _ _ fact462 Shared03.fact673 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1359 : ¬(T1Space (sp62)) :=
  have _h2819 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2820 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic31 _ _ _ Shared02.fact402 («conditional_rule.product-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1360 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h2823 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2824 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic92 _ _ _ Shared02.fact396 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1361 : ¬(T2Space (sp62)) :=
  have _h2827 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2828 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic31 _ _ _ Shared02.fact403 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1362 : TopologyByExample.DSpace (sp62) :=
  propLogic29 _ _ _ fact533 Shared03.fact642 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1363 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic29 _ _ _ fact1338 Shared03.fact644 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1364 : TopologyByExample.SoberSpace (sp62) :=
  propLogic29 _ _ _ fact477 Shared03.fact643 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1365 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h2837 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2838 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic27 _ _ _ fact455 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1366 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h2841 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2842 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic32 _ _ _ _ _ fact463 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1367 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h2845 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2846 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic27 _ _ _ fact471 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1368 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h2849 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2850 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic27 _ _ _ fact475 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1369 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  have _h2853 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2854 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic27 _ _ _ fact478 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1370 : ¬(CompactSpace (sp62)) :=
  have _h2857 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2858 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic27 _ _ _ fact481 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1371 : ¬(LocallyCompactSpace (sp62)) :=
  have _h2861 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2862 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic57 _ _ _ fact474 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1372 : ¬(PrespectralSpace (sp62)) :=
  have _h2865 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2866 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic27 _ _ _ fact470 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1373 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  have _h2869 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2870 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic56 _ _ _ _ _ Shared03.fact649 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1374 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h2873 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2874 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic27 _ _ _ fact486 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1375 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h2877 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2878 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic27 _ _ _ fact469 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1376 : ¬(Finite (sp62)) :=
  have _h2881 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2882 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic27 _ _ _ fact489 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1377 : ¬(Countable (sp62)) :=
  have _h2885 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2886 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic27 _ _ _ fact493 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1378 : FirstCountableTopology (sp62) :=
  propLogic29 _ _ _ fact495 Shared03.fact662 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1379 : ¬(SecondCountableTopology (sp62)) :=
  have _h2891 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic10 _ _ fact500 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1380 : BaireSpace (sp62) :=
  have _h2894 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2895 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition917
  propLogic55 _ _ _ _ _ _ _ fact1282 Shared03.fact640 Shared03.fact644 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1381 : T0Space (sp62) :=
  propLogic29 _ _ _ fact503 Shared03.fact672 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1382 : TopologyByExample.TDSpace (sp65) :=
  propLogic20 _ _ _ fact462 Shared03.fact583 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1383 : T1Space (sp65) :=
  propLogic20 _ _ _ fact461 Shared03.fact528 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1384 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h2904 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2905 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic66 _ _ _ Shared03.fact616 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1385 : ¬(T2Space (sp65)) :=
  have _h2908 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2909 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic16 _ _ _ Shared03.fact631 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1386 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic20 _ _ _ fact1338 Shared03.fact930 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1387 : TopologyByExample.SoberSpace (sp65) :=
  propLogic20 _ _ _ fact477 Shared03.fact929 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1388 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h2916 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2917 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic16 _ _ _ Shared03.fact531 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1389 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h2920 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2921 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic23 _ _ _ _ _ Shared03.fact573 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1390 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h2924 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2925 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic16 _ _ _ Shared03.fact537 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1391 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h2928 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2929 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic16 _ _ _ Shared03.fact536 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1392 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h2932 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2933 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic16 _ _ _ Shared03.fact529 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1393 : ¬(Finite (sp65)) :=
  have _h2936 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2937 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic16 _ _ _ Shared03.fact559 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1394 : BaireSpace (sp65) :=
  have _h2940 : Nonempty TopologyByExample.HalfDisc := condition542
  have _h2941 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic63 _ _ _ _ _ _ _ fact1282 Shared03.fact608 Shared03.fact930 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1395 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic11 _ _ fact615 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact1396 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic11 _ _ fact620 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1397 : ¬(T1Space (sp2)) :=
  propLogic1 _ _ fact1396 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp2)))
private theorem fact1398 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic11 _ _ fact631 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1399 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic1 _ _ fact1398 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact1400 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact1401 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have _h2958 : Nonempty (sp36) := condition616
  propLogic14 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp36)))
private theorem fact1402 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic10 _ _ fact1401 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact1403 : ¬(T2Space (sp2)) :=
  propLogic50 _ _ _ fact1400 fact1402 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1404 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic11 _ _ fact621 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1405 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic11 _ _ fact622 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1406 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic10 _ _ fact623 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1407 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic115 _ _ _ fact624 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1408 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic11 _ _ fact625 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1409 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic11 _ _ fact626 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1410 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic11 _ _ fact627 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1411 : CompactSpace (sp2) :=
  propLogic13 _ _ fact628 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1412 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic11 _ _ fact629 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1413 : ¬(PrespectralSpace (sp2)) :=
  propLogic11 _ _ fact630 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1414 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic11 _ _ fact632 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1415 : LocallyPathConnectedSpace (sp2) :=
  propLogic12 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp14)))
private theorem fact1416 : LocallyConnectedSpace (sp2) :=
  propLogic5 _ _ fact1415 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp2)))
private theorem fact1417 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic12 _ («conditional_rule.closed-extension-separable» (X := (sp14)))
private theorem fact1418 : ¬(SecondCountableTopology (sp2)) :=
  propLogic11 _ _ fact637 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1419 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic109 _ _ _ _ fact1416 fact1417 fact1418 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (sp2)))
private theorem fact1420 : ¬(Finite (sp2)) :=
  propLogic11 _ _ fact634 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1421 : ¬(Countable (sp2)) :=
  propLogic11 _ _ fact635 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1422 : FirstCountableTopology (sp2) :=
  propLogic13 _ _ fact636 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1423 : BaireSpace (sp2) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1424 : T0Space (sp2) :=
  propLogic13 _ _ fact639 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1425 : TopologyByExample.TDSpace (sp12) :=
  propLogic6 _ _ fact1260 («conditional_rule.open-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1426 : Nonempty (sp32) := by
  have h3008 : Nonempty TopologyByExample.HalfDisc := condition542
  let : Nonempty TopologyByExample.HalfDisc := h3008
  have h3007 : Nonempty (sp32) := inferInstance
  exact h3007
private theorem fact1427 : ¬(T1Space (sp12)) :=
  have _h3009 : Nonempty (sp32) := condition1426
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp32)))
private theorem fact1428 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h3012 : Nonempty (sp32) := condition1426
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp32)))
private theorem fact1429 : ¬(T2Space (sp12)) :=
  have _h3015 : Nonempty (sp32) := condition1426
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp32)))
private theorem fact1430 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic18 _ _ fact1264 («conditional_rule.open-extension-d-space» (X := (sp32)))
private theorem fact1431 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic18 _ _ fact1265 («conditional_rule.open-extension-well-filtered» (X := (sp32)))
private theorem fact1432 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic18 _ _ fact1266 («conditional_rule.open-extension-sober» (X := (sp32)))
private theorem fact1433 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic18 _ _ fact1267 («conditional_rule.open-extension-alexandrov» (X := (sp32)))
private theorem fact1434 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic18 _ _ fact1268 («conditional_rule.open-extension-scott» (X := (sp32)))
private theorem fact1435 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic18 _ _ fact1269 («conditional_rule.open-extension-b-space» (X := (sp32)))
private theorem fact1436 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic18 _ _ fact1270 («conditional_rule.open-extension-c-space» (X := (sp32)))
private theorem fact1437 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic18 _ _ fact1271 («conditional_rule.open-extension-core-compact» (X := (sp32)))
private theorem fact1438 : CompactSpace (sp12) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp32)))
private theorem fact1439 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic18 _ _ fact1273 («conditional_rule.open-extension-locally-compact» (X := (sp32)))
private theorem fact1440 : ¬(PrespectralSpace (sp12)) :=
  propLogic18 _ _ fact1274 («conditional_rule.open-extension-compact-open-basis» (X := (sp32)))
private theorem fact1441 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic18 _ _ fact1275 («conditional_rule.open-extension-coherent» (X := (sp32)))
private theorem fact1442 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic18 _ _ fact1276 («conditional_rule.open-extension-noetherian» (X := (sp32)))
private theorem fact1443 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h3044 : Nonempty (sp32) := condition1426
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1444 : ¬(Finite (sp12)) :=
  propLogic18 _ _ fact1278 («conditional_rule.open-extension-finite» (X := (sp32)))
private theorem fact1445 : ¬(Countable (sp12)) :=
  propLogic18 _ _ fact1279 («conditional_rule.open-extension-countable» (X := (sp32)))
private theorem fact1446 : FirstCountableTopology (sp12) :=
  propLogic6 _ _ fact1280 («conditional_rule.open-extension-first-countable» (X := (sp32)))
private theorem fact1447 : ¬(SecondCountableTopology (sp12)) :=
  propLogic18 _ _ fact1281 («conditional_rule.open-extension-second-countable» (X := (sp32)))
private theorem fact1448 : BaireSpace (sp12) :=
  propLogic6 _ _ fact1283 («conditional_rule.open-extension-baire» (X := (sp32)))
private theorem fact1449 : T0Space (sp12) :=
  propLogic6 _ _ fact1284 («conditional_rule.open-extension-t0» (X := (sp32)))
private theorem fact1450 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic11 _ _ fact665 («conditional_rule.closed-extension-t-d» (X := (sp6)))
private theorem fact1451 : ¬(T1Space (sp1)) :=
  propLogic1 _ _ fact1450 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp1)))
private theorem fact1452 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic11 _ _ fact682 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact1453 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic1 _ _ fact1452 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1454 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp6)))
private theorem fact1455 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h3071 : Nonempty (sp16) := condition667
  propLogic14 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp16)))
private theorem fact1456 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic10 _ _ fact1455 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp6)))
private theorem fact1457 : ¬(T2Space (sp1)) :=
  propLogic50 _ _ _ fact1454 fact1456 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1458 : TopologyByExample.DSpace (sp1) :=
  propLogic13 _ _ fact671 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1459 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic11 _ _ fact672 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1460 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic11 _ _ fact673 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1461 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic10 _ _ fact674 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1462 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic115 _ _ _ fact675 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1463 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic11 _ _ fact676 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1464 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic11 _ _ fact677 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1465 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic11 _ _ fact678 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1466 : CompactSpace (sp1) :=
  propLogic13 _ _ fact679 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1467 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic11 _ _ fact680 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1468 : ¬(PrespectralSpace (sp1)) :=
  propLogic11 _ _ fact681 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1469 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic11 _ _ fact683 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1470 : LocallyPathConnectedSpace (sp1) :=
  propLogic12 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp6)))
private theorem fact1471 : LocallyConnectedSpace (sp1) :=
  propLogic5 _ _ fact1470 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact1472 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic12 _ («conditional_rule.closed-extension-separable» (X := (sp6)))
private theorem fact1473 : ¬(SecondCountableTopology (sp1)) :=
  propLogic11 _ _ fact688 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1474 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic109 _ _ _ _ fact1471 fact1472 fact1473 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (sp1)))
private theorem fact1475 : ¬(Finite (sp1)) :=
  propLogic11 _ _ fact685 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1476 : ¬(Countable (sp1)) :=
  propLogic11 _ _ fact686 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1477 : FirstCountableTopology (sp1) :=
  propLogic13 _ _ fact687 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1478 : BaireSpace (sp1) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1479 : T0Space (sp1) :=
  propLogic13 _ _ fact690 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1480 : TopologyByExample.TDSpace (sp9) :=
  propLogic13 _ _ fact691 («conditional_rule.closed-extension-t-d» (X := (sp28)))
private theorem fact1481 : TopologyByExample.PathPreconnectedSpace (sp9) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp28)))
private theorem fact1482 : PreconnectedSpace (sp9) :=
  propLogic5 _ _ fact1481 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp9)))
private theorem fact1483 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic12 _ («conditional_rule.closed-extension-isolated-point» (X := (sp28)))
private theorem fact1484 : PreconnectedSpace (sp28) :=
  propLogic12 _ («conditional_rule.open-extension-connected» (X := (sp52)))
private theorem fact1485 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact467 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact1486 : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact1485 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1487 : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic33 _ _ _ fact451 fact1486 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
private theorem fact1488 : ¬(TotallyDisconnectedSpace (sp52)) :=
  propLogic26 _ _ _ fact1487 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1489 : ¬(TopologyByExample.HasDispersionPoint (sp28)) :=
  propLogic132 _ _ fact1488 («conditional_rule.open-extension-dispersion-point» (X := (sp52)))
private theorem fact1490 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
private theorem fact1491 : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogic133 _ _ _ fact1490 fact497 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
private theorem fact1492 : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact1491 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
private theorem fact1493 : ¬(CompletelyNormalSpace (sp52)) :=
  propLogic26 _ _ _ fact1492 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1494 : ¬(CompletelyNormalSpace (sp28)) :=
  propLogic18 _ _ fact1493 («conditional_rule.open-extension-completely-normal» (X := (sp52)))
private theorem fact1495 : ¬(TopologyByExample.BiconnectedSpace (sp28)) :=
  propLogic134 _ _ _ _ fact693 fact1489 fact1494 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp28)) (h1 := h1) (h3 := h3))
private theorem fact1496 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic135 _ _ _ fact1484 fact1495 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp28)))
private theorem fact1497 : ¬(Subsingleton (sp9)) :=
  propLogic1 _ _ fact1496 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp9)))
private theorem fact1498 : ¬(T1Space (sp9)) :=
  propLogic67 _ _ _ _ fact1482 fact1483 fact1497 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp9)))
private theorem fact1499 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic11 _ _ fact707 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1500 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic1 _ _ fact1499 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp9)))
private theorem fact1501 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp28)) :=
  have _h3162 : Nonempty (sp52) := condition692
  propLogic14 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp52)))
private theorem fact1502 : ¬(TopologyByExample.ArcConnectedSpace (sp9)) :=
  propLogic10 _ _ fact1501 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp28)))
private theorem fact1503 : ¬(T2Space (sp9)) :=
  propLogic50 _ _ _ fact1481 fact1502 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp9)))
private theorem fact1504 : TopologyByExample.DSpace (sp9) :=
  propLogic13 _ _ fact696 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1505 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic11 _ _ fact697 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1506 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic11 _ _ fact698 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1507 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic10 _ _ fact699 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1508 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic115 _ _ _ fact700 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1509 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic11 _ _ fact701 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1510 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic11 _ _ fact702 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1511 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic11 _ _ fact703 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1512 : CompactSpace (sp9) :=
  propLogic13 _ _ fact704 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1513 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic11 _ _ fact705 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1514 : ¬(PrespectralSpace (sp9)) :=
  propLogic11 _ _ fact706 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1515 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic11 _ _ fact708 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1516 : LocallyPathConnectedSpace (sp9) :=
  propLogic12 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp28)))
private theorem fact1517 : LocallyConnectedSpace (sp9) :=
  propLogic5 _ _ fact1516 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp9)))
private theorem fact1518 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic12 _ («conditional_rule.closed-extension-separable» (X := (sp28)))
private theorem fact1519 : ¬(SecondCountableTopology (sp9)) :=
  propLogic11 _ _ fact713 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1520 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic109 _ _ _ _ fact1517 fact1518 fact1519 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (sp9)))
private theorem fact1521 : ¬(Finite (sp9)) :=
  propLogic11 _ _ fact710 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1522 : ¬(Countable (sp9)) :=
  propLogic11 _ _ fact711 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1523 : FirstCountableTopology (sp9) :=
  propLogic13 _ _ fact712 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1524 : BaireSpace (sp9) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1525 : T0Space (sp9) :=
  propLogic13 _ _ fact715 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1526 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic18 _ _ fact1333 («conditional_rule.open-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1527 : Nonempty (sp43) := by
  have h3214 : Nonempty TopologyByExample.HalfDisc := condition542
  let : Nonempty TopologyByExample.HalfDisc := h3214
  have h3213 : Nonempty (sp43) := inferInstance
  exact h3213
private theorem fact1528 : ¬(T1Space (sp20)) :=
  have _h3215 : Nonempty (sp43) := condition1527
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp43)))
private theorem fact1529 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h3218 : Nonempty (sp43) := condition1527
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp43)))
private theorem fact1530 : ¬(T2Space (sp20)) :=
  have _h3221 : Nonempty (sp43) := condition1527
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp43)))
private theorem fact1531 : TopologyByExample.DSpace (sp20) :=
  propLogic6 _ _ fact1337 («conditional_rule.open-extension-d-space» (X := (sp43)))
private theorem fact1532 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic6 _ _ fact1339 («conditional_rule.open-extension-well-filtered» (X := (sp43)))
private theorem fact1533 : TopologyByExample.SoberSpace (sp20) :=
  propLogic6 _ _ fact1340 («conditional_rule.open-extension-sober» (X := (sp43)))
private theorem fact1534 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic18 _ _ fact1341 («conditional_rule.open-extension-alexandrov» (X := (sp43)))
private theorem fact1535 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic18 _ _ fact1342 («conditional_rule.open-extension-scott» (X := (sp43)))
private theorem fact1536 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic18 _ _ fact1343 («conditional_rule.open-extension-b-space» (X := (sp43)))
private theorem fact1537 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic18 _ _ fact1344 («conditional_rule.open-extension-c-space» (X := (sp43)))
private theorem fact1538 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic18 _ _ fact1345 («conditional_rule.open-extension-core-compact» (X := (sp43)))
private theorem fact1539 : CompactSpace (sp20) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp43)))
private theorem fact1540 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic18 _ _ fact1347 («conditional_rule.open-extension-locally-compact» (X := (sp43)))
private theorem fact1541 : ¬(PrespectralSpace (sp20)) :=
  propLogic18 _ _ fact1348 («conditional_rule.open-extension-compact-open-basis» (X := (sp43)))
private theorem fact1542 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic18 _ _ fact1349 («conditional_rule.open-extension-coherent» (X := (sp43)))
private theorem fact1543 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic18 _ _ fact1350 («conditional_rule.open-extension-noetherian» (X := (sp43)))
private theorem fact1544 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h3250 : Nonempty (sp43) := condition1527
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact1545 : ¬(Finite (sp20)) :=
  propLogic18 _ _ fact1352 («conditional_rule.open-extension-finite» (X := (sp43)))
private theorem fact1546 : ¬(Countable (sp20)) :=
  propLogic18 _ _ fact1353 («conditional_rule.open-extension-countable» (X := (sp43)))
private theorem fact1547 : FirstCountableTopology (sp20) :=
  propLogic6 _ _ fact1354 («conditional_rule.open-extension-first-countable» (X := (sp43)))
private theorem fact1548 : ¬(SecondCountableTopology (sp20)) :=
  propLogic18 _ _ fact1355 («conditional_rule.open-extension-second-countable» (X := (sp43)))
private theorem fact1549 : BaireSpace (sp20) :=
  propLogic6 _ _ fact1356 («conditional_rule.open-extension-baire» (X := (sp43)))
private theorem fact1550 : T0Space (sp20) :=
  propLogic6 _ _ fact1357 («conditional_rule.open-extension-t0» (X := (sp43)))
private theorem fact1551 : TopologyByExample.TDSpace (sp39) :=
  propLogic6 _ _ fact1382 («conditional_rule.open-extension-t-d» (X := (sp65)))
private theorem fact1552 : ¬(T1Space (sp39)) :=
  have _h3267 : Nonempty (sp65) := condition666
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact1553 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h3270 : Nonempty (sp65) := condition666
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact1554 : ¬(T2Space (sp39)) :=
  have _h3273 : Nonempty (sp65) := condition666
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact1555 : TopologyByExample.DSpace (sp39) :=
  propLogic6 _ _ fact534 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact1556 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic6 _ _ fact1386 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact1557 : TopologyByExample.SoberSpace (sp39) :=
  propLogic6 _ _ fact1387 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact1558 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic18 _ _ fact1388 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact1559 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic18 _ _ fact1389 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact1560 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic18 _ _ fact1390 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact1561 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic18 _ _ fact1391 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact1562 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic18 _ _ fact544 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact1563 : CompactSpace (sp39) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact1564 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic18 _ _ fact548 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact1565 : ¬(PrespectralSpace (sp39)) :=
  propLogic18 _ _ fact550 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact1566 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic18 _ _ fact552 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact1567 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic18 _ _ fact554 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact1568 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h3302 : Nonempty (sp65) := condition666
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1569 : ¬(Finite (sp39)) :=
  propLogic18 _ _ fact1393 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact1570 : ¬(Countable (sp39)) :=
  propLogic18 _ _ fact558 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact1571 : FirstCountableTopology (sp39) :=
  propLogic6 _ _ fact560 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact1572 : ¬(SecondCountableTopology (sp39)) :=
  propLogic18 _ _ fact562 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact1573 : BaireSpace (sp39) :=
  propLogic6 _ _ fact1394 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact1574 : T0Space (sp39) :=
  propLogic6 _ _ fact565 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact1575 : TopologyByExample.TDSpace (sp18) :=
  propLogic6 _ _ Shared00.fact1230 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1576 : Nonempty TopologyByExample.Helly.Space := by
  have h3320 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h3320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1577 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := by
  have h3321 : Nonempty TopologyByExample.Helly.Space := condition1576
  let : Nonempty TopologyByExample.Helly.Space := h3321
  have h3319 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := inferInstance
  exact h3319
private theorem fact1578 : ¬(T1Space (sp18)) :=
  have _h3322 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := condition1577
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1579 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h3325 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := condition1577
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1580 : ¬(T2Space (sp18)) :=
  have _h3328 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := condition1577
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1581 : TopologyByExample.DSpace (sp18) :=
  propLogic6 _ _ Shared00.fact1212 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1582 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic18 _ _ Shared00.fact1234 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1583 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic18 _ _ Shared00.fact1227 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1584 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic17 _ _ Shared00.fact1197 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1585 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic24 _ _ _ Shared00.fact1224 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1586 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic18 _ _ Shared00.fact1201 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1587 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic18 _ _ Shared00.fact1202 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1588 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic6 _ _ Shared00.fact1209 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1589 : CompactSpace (sp18) :=
  propLogic6 _ _ Shared00.fact1206 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1590 : LocallyCompactSpace (sp18) :=
  propLogic6 _ _ Shared00.fact1219 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1591 : ¬(PrespectralSpace (sp18)) :=
  propLogic18 _ _ Shared00.fact1207 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1592 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic18 _ _ Shared00.fact1204 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1593 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic18 _ _ Shared00.fact1222 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1594 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h3357 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := condition1577
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1595 : ¬(Finite (sp18)) :=
  propLogic18 _ _ Shared00.fact1214 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1596 : ¬(Countable (sp18)) :=
  propLogic18 _ _ Shared00.fact1210 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1597 : FirstCountableTopology (sp18) :=
  propLogic6 _ _ Shared00.fact1217 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1598 : ¬(SecondCountableTopology (sp18)) :=
  propLogic18 _ _ Shared00.fact1225 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1599 : BaireSpace (sp18) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1600 : T0Space (sp18) :=
  propLogic6 _ _ Shared00.fact1232 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1601 : TopologyByExample.TDSpace (sp63) :=
  propLogic20 _ _ _ Shared02.fact292 Shared03.fact583 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1602 : T1Space (sp63) :=
  propLogic20 _ _ _ Shared02.fact285 Shared03.fact528 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1603 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h3376 : Nonempty TopologyByExample.Helly.Space := condition1576
  have _h3377 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic66 _ _ _ Shared03.fact616 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1604 : ¬(T2Space (sp63)) :=
  have _h3380 : Nonempty TopologyByExample.Helly.Space := condition1576
  have _h3381 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic16 _ _ _ Shared03.fact631 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1605 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic20 _ _ _ Shared02.fact320 Shared03.fact930 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1606 : TopologyByExample.SoberSpace (sp63) :=
  propLogic20 _ _ _ Shared02.fact318 Shared03.fact929 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1607 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h3388 : Nonempty TopologyByExample.Helly.Space := condition1576
  have _h3389 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic16 _ _ _ Shared03.fact531 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1608 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h3392 : Nonempty TopologyByExample.Helly.Space := condition1576
  have _h3393 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic23 _ _ _ _ _ Shared03.fact573 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1609 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h3396 : Nonempty TopologyByExample.Helly.Space := condition1576
  have _h3397 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic16 _ _ _ Shared03.fact537 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1610 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h3400 : Nonempty TopologyByExample.Helly.Space := condition1576
  have _h3401 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic16 _ _ _ Shared03.fact536 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1611 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h3404 : Nonempty TopologyByExample.Helly.Space := condition1576
  have _h3405 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic16 _ _ _ Shared03.fact529 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1612 : ¬(Finite (sp63)) :=
  have _h3408 : Nonempty TopologyByExample.Helly.Space := condition1576
  have _h3409 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic16 _ _ _ Shared03.fact559 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1613 : BaireSpace (sp63) :=
  have _h3412 : Nonempty TopologyByExample.Helly.Space := condition1576
  have _h3413 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition543
  propLogic63 _ _ _ _ _ _ _ Shared02.fact299 Shared03.fact608 Shared03.fact930 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1614 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic18 _ _ fact716 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1615 : ¬(T1Space (sp46)) :=
  have _h3418 : Nonempty (sp68) := condition838
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1616 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h3421 : Nonempty (sp68) := condition838
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1617 : ¬(T2Space (sp46)) :=
  have _h3424 : Nonempty (sp68) := condition838
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1618 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic18 _ _ fact720 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1619 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic18 _ _ fact721 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1620 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic18 _ _ fact722 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1621 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic17 _ _ fact723 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1622 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic24 _ _ _ fact724 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1623 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic18 _ _ fact725 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1624 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic18 _ _ fact726 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1625 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic18 _ _ fact727 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1626 : ¬(CompactSpace (sp46)) :=
  propLogic18 _ _ fact728 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1627 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic18 _ _ fact729 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1628 : ¬(PrespectralSpace (sp46)) :=
  propLogic18 _ _ fact730 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1629 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic6 _ _ fact732 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1630 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic18 _ _ fact733 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1631 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h3453 : Nonempty (sp68) := condition838
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1632 : ¬(Finite (sp46)) :=
  propLogic18 _ _ fact735 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1633 : ¬(Countable (sp46)) :=
  propLogic18 _ _ fact736 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1634 : FirstCountableTopology (sp46) :=
  propLogic6 _ _ fact737 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1635 : ¬(SecondCountableTopology (sp46)) :=
  propLogic18 _ _ fact738 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1636 : BaireSpace (sp46) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1637 : T0Space (sp46) :=
  propLogic6 _ _ fact740 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1638 : TopologyByExample.TDSpace (sp61) :=
  propLogic73 _ _ _ fact462 Shared03.fact265 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1639 : ¬(T1Space (sp61)) :=
  propLogic16 _ _ _ Shared03.fact266 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1640 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic16 _ _ _ Shared03.fact258 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1641 : ¬(T2Space (sp61)) :=
  propLogic16 _ _ _ Shared03.fact267 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1642 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic16 _ _ _ Shared03.fact252 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1643 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic16 _ _ _ Shared03.fact257 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1644 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic16 _ _ _ Shared03.fact264 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1645 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic21 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1646 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic16 _ _ _ Shared03.fact253 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1647 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic21 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1648 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic21 _ _ _ fact475 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1649 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic21 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1650 : ¬(CompactSpace (sp61)) :=
  propLogic21 _ _ _ fact481 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1651 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic21 _ _ _ fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1652 : ¬(PrespectralSpace (sp61)) :=
  propLogic21 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1653 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic73 _ _ _ fact731 Shared03.fact245 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1654 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic21 _ _ _ fact486 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1655 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic16 _ _ _ Shared03.fact268 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1656 : ¬(Finite (sp61)) :=
  propLogic16 _ _ _ Shared03.fact254 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1657 : ¬(Countable (sp61)) :=
  propLogic16 _ _ _ Shared03.fact251 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1658 : FirstCountableTopology (sp61) :=
  propLogic73 _ _ _ fact495 Shared03.fact255 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1659 : ¬(SecondCountableTopology (sp61)) :=
  propLogic16 _ _ _ Shared03.fact263 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1660 : BaireSpace (sp61) :=
  propLogic73 _ _ _ fact1282 Shared03.fact242 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1661 : T0Space (sp61) :=
  propLogic73 _ _ _ fact503 Shared03.fact256 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1662 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic18 _ _ fact765 («conditional_rule.closed-extension-t-d» (X := (sp56)))
private theorem fact1663 : ¬(T1Space (sp30)) :=
  have _h3518 : Nonempty (sp56) := condition863
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp56)))
private theorem fact1664 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3521 : Nonempty (sp56) := condition863
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp56)))
private theorem fact1665 : ¬(T2Space (sp30)) :=
  have _h3524 : Nonempty (sp56) := condition863
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp56)))
private theorem fact1666 : TopologyByExample.DSpace (sp30) :=
  propLogic6 _ _ fact769 («conditional_rule.closed-extension-d-space» (X := (sp56)))
private theorem fact1667 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic18 _ _ fact770 («conditional_rule.closed-extension-well-filtered» (X := (sp56)))
private theorem fact1668 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic18 _ _ fact771 («conditional_rule.closed-extension-sober» (X := (sp56)))
private theorem fact1669 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic17 _ _ fact772 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp56)))
private theorem fact1670 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic24 _ _ _ fact773 («conditional_rule.closed-extension-scott» (X := (sp56)))
private theorem fact1671 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic18 _ _ fact774 («conditional_rule.closed-extension-b-space» (X := (sp56)))
private theorem fact1672 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic18 _ _ fact775 («conditional_rule.closed-extension-c-space» (X := (sp56)))
private theorem fact1673 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic18 _ _ fact776 («conditional_rule.closed-extension-core-compact» (X := (sp56)))
private theorem fact1674 : ¬(CompactSpace (sp30)) :=
  propLogic18 _ _ fact777 («conditional_rule.closed-extension-compact» (X := (sp56)))
private theorem fact1675 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic18 _ _ fact778 («conditional_rule.closed-extension-locally-compact» (X := (sp56)))
private theorem fact1676 : ¬(PrespectralSpace (sp30)) :=
  propLogic18 _ _ fact779 («conditional_rule.closed-extension-compact-open-basis» (X := (sp56)))
private theorem fact1677 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic6 _ _ fact780 («conditional_rule.closed-extension-coherent» (X := (sp56)))
private theorem fact1678 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic18 _ _ fact781 («conditional_rule.closed-extension-noetherian» (X := (sp56)))
private theorem fact1679 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3553 : Nonempty (sp56) := condition863
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1680 : ¬(Finite (sp30)) :=
  propLogic18 _ _ fact783 («conditional_rule.closed-extension-finite» (X := (sp56)))
private theorem fact1681 : ¬(Countable (sp30)) :=
  propLogic18 _ _ fact784 («conditional_rule.closed-extension-countable» (X := (sp56)))
private theorem fact1682 : FirstCountableTopology (sp30) :=
  propLogic6 _ _ fact785 («conditional_rule.closed-extension-first-countable» (X := (sp56)))
private theorem fact1683 : ¬(SecondCountableTopology (sp30)) :=
  propLogic18 _ _ fact786 («conditional_rule.closed-extension-second-countable» (X := (sp56)))
private theorem fact1684 : BaireSpace (sp30) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp56)))
private theorem fact1685 : T0Space (sp30) :=
  propLogic6 _ _ fact788 («conditional_rule.closed-extension-t0» (X := (sp56)))
private theorem fact1686 : TopologyByExample.TDSpace (sp58) :=
  propLogic6 _ _ fact813 («conditional_rule.closed-extension-t-d» (X := (sp73)))
private theorem fact1687 : ¬(T1Space (sp58)) :=
  have _h3570 : Nonempty (sp73) := condition888
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp73)))
private theorem fact1688 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h3573 : Nonempty (sp73) := condition888
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp73)))
private theorem fact1689 : ¬(T2Space (sp58)) :=
  have _h3576 : Nonempty (sp73) := condition888
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp73)))
private theorem fact1690 : TopologyByExample.DSpace (sp58) :=
  propLogic6 _ _ fact817 («conditional_rule.closed-extension-d-space» (X := (sp73)))
private theorem fact1691 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic18 _ _ fact818 («conditional_rule.closed-extension-well-filtered» (X := (sp73)))
private theorem fact1692 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic18 _ _ fact819 («conditional_rule.closed-extension-sober» (X := (sp73)))
private theorem fact1693 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic17 _ _ fact820 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp73)))
private theorem fact1694 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic24 _ _ _ fact821 («conditional_rule.closed-extension-scott» (X := (sp73)))
private theorem fact1695 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic18 _ _ fact822 («conditional_rule.closed-extension-b-space» (X := (sp73)))
private theorem fact1696 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic18 _ _ fact823 («conditional_rule.closed-extension-c-space» (X := (sp73)))
private theorem fact1697 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic18 _ _ fact824 («conditional_rule.closed-extension-core-compact» (X := (sp73)))
private theorem fact1698 : ¬(CompactSpace (sp58)) :=
  propLogic18 _ _ fact825 («conditional_rule.closed-extension-compact» (X := (sp73)))
private theorem fact1699 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic18 _ _ fact826 («conditional_rule.closed-extension-locally-compact» (X := (sp73)))
private theorem fact1700 : ¬(PrespectralSpace (sp58)) :=
  propLogic18 _ _ fact827 («conditional_rule.closed-extension-compact-open-basis» (X := (sp73)))
private theorem fact1701 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic6 _ _ fact828 («conditional_rule.closed-extension-coherent» (X := (sp73)))
private theorem fact1702 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic18 _ _ fact829 («conditional_rule.closed-extension-noetherian» (X := (sp73)))
private theorem fact1703 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h3605 : Nonempty (sp73) := condition888
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact1704 : ¬(Finite (sp58)) :=
  propLogic18 _ _ fact831 («conditional_rule.closed-extension-finite» (X := (sp73)))
private theorem fact1705 : ¬(Countable (sp58)) :=
  propLogic18 _ _ fact832 («conditional_rule.closed-extension-countable» (X := (sp73)))
private theorem fact1706 : FirstCountableTopology (sp58) :=
  propLogic6 _ _ fact833 («conditional_rule.closed-extension-first-countable» (X := (sp73)))
private theorem fact1707 : ¬(SecondCountableTopology (sp58)) :=
  propLogic18 _ _ fact834 («conditional_rule.closed-extension-second-countable» (X := (sp73)))
private theorem fact1708 : BaireSpace (sp58) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp73)))
private theorem fact1709 : T0Space (sp58) :=
  propLogic6 _ _ fact836 («conditional_rule.closed-extension-t0» (X := (sp73)))
private theorem fact1710 : ¬(TopologyByExample.TDSpace (sp67)) :=
  propLogic31 _ _ _ Shared03.fact138 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1711 : ¬(T1Space (sp67)) :=
  propLogic31 _ _ _ Shared03.fact455 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1712 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic31 _ _ _ Shared03.fact453 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1713 : ¬(T2Space (sp67)) :=
  propLogic31 _ _ _ Shared03.fact456 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1714 : TopologyByExample.DSpace (sp67) :=
  propLogic72 _ _ _ fact533 Shared03.fact444 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1715 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic72 _ _ _ fact1338 Shared03.fact446 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1716 : TopologyByExample.SoberSpace (sp67) :=
  propLogic72 _ _ _ fact477 Shared03.fact445 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1717 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic27 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1718 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic27 _ _ _ fact463 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1719 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic27 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1720 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic27 _ _ _ fact475 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1721 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic27 _ _ _ fact478 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1722 : ¬(CompactSpace (sp67)) :=
  propLogic27 _ _ _ fact481 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1723 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic27 _ _ _ fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1724 : ¬(PrespectralSpace (sp67)) :=
  propLogic27 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1725 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic72 _ _ _ fact731 Shared03.fact448 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1726 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic27 _ _ _ fact486 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1727 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic27 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1728 : ¬(Finite (sp67)) :=
  propLogic27 _ _ _ fact489 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1729 : ¬(Countable (sp67)) :=
  propLogic27 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1730 : FirstCountableTopology (sp67) :=
  propLogic72 _ _ _ fact495 Shared03.fact452 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1731 : ¬(SecondCountableTopology (sp67)) :=
  propLogic27 _ _ _ fact500 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1732 : BaireSpace (sp67) :=
  propLogic72 _ _ _ fact1282 Shared03.fact447 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1733 : T0Space (sp67) :=
  propLogic72 _ _ _ fact503 Shared03.fact142 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1734 : TopologyByExample.TDSpace (sp70) :=
  propLogic13 _ _ fact462 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1735 : ¬(T1Space (sp70)) :=
  have _h3670 : Nonempty TopologyByExample.HalfDisc := condition542
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1736 : ¬(TopologyByExample.KCSpace (sp70)) :=
  have _h3673 : Nonempty TopologyByExample.HalfDisc := condition542
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1737 : ¬(T2Space (sp70)) :=
  have _h3676 : Nonempty TopologyByExample.HalfDisc := condition542
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1738 : TopologyByExample.DSpace (sp70) :=
  propLogic13 _ _ fact533 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1739 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic13 _ _ fact1338 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1740 : TopologyByExample.SoberSpace (sp70) :=
  propLogic13 _ _ fact477 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1741 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic10 _ _ fact455 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HalfDisc)))
private theorem fact1742 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic115 _ _ _ fact463 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1743 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic11 _ _ fact471 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1744 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic11 _ _ fact475 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1745 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic11 _ _ fact478 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1746 : ¬(CompactSpace (sp70)) :=
  propLogic11 _ _ fact481 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1747 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic11 _ _ fact474 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1748 : ¬(PrespectralSpace (sp70)) :=
  propLogic11 _ _ fact470 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1749 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic13 _ _ fact731 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1750 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic11 _ _ fact486 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1751 : ¬(ZeroDimensionalSpace (sp70)) :=
  have _h3705 : Nonempty TopologyByExample.HalfDisc := condition542
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1752 : ¬(Finite (sp70)) :=
  propLogic11 _ _ fact489 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1753 : ¬(Countable (sp70)) :=
  propLogic11 _ _ fact493 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1754 : FirstCountableTopology (sp70) :=
  propLogic13 _ _ fact495 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1755 : ¬(SecondCountableTopology (sp70)) :=
  propLogic11 _ _ fact500 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1756 : BaireSpace (sp70) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1757 : T0Space (sp70) :=
  propLogic13 _ _ fact503 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1758 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic11 _ _ fact837 («conditional_rule.closed-extension-t-d» (X := (sp48)))
private theorem fact1759 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic11 _ _ fact842 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1760 : ¬(T1Space (sp19)) :=
  propLogic1 _ _ fact1759 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp19)))
private theorem fact1761 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic11 _ _ fact843 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1762 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic3 _ _ fact1761 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp19)))
private theorem fact1763 : TopologyByExample.PathPreconnectedSpace (sp19) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp48)))
private theorem fact1764 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp48)) :=
  have _h3734 : Nonempty (sp68) := condition838
  propLogic14 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp68)))
private theorem fact1765 : ¬(TopologyByExample.ArcConnectedSpace (sp19)) :=
  propLogic10 _ _ fact1764 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp48)))
private theorem fact1766 : ¬(T2Space (sp19)) :=
  propLogic50 _ _ _ fact1763 fact1765 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp19)))
private theorem fact1767 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic11 _ _ fact844 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1768 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic10 _ _ fact845 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1769 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic115 _ _ _ fact846 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1770 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic11 _ _ fact847 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1771 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic11 _ _ fact848 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1772 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic11 _ _ fact849 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1773 : CompactSpace (sp19) :=
  propLogic13 _ _ fact850 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1774 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic11 _ _ fact851 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1775 : ¬(PrespectralSpace (sp19)) :=
  propLogic11 _ _ fact852 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1776 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic13 _ _ fact853 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1777 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic11 _ _ fact854 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1778 : LocallyPathConnectedSpace (sp19) :=
  propLogic12 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp48)))
private theorem fact1779 : LocallyConnectedSpace (sp19) :=
  propLogic5 _ _ fact1778 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp19)))
private theorem fact1780 : TopologicalSpace.SeparableSpace (sp19) :=
  propLogic12 _ («conditional_rule.closed-extension-separable» (X := (sp48)))
private theorem fact1781 : ¬(SecondCountableTopology (sp19)) :=
  propLogic11 _ _ fact859 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1782 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic109 _ _ _ _ fact1779 fact1780 fact1781 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (sp19)))
private theorem fact1783 : ¬(Finite (sp19)) :=
  propLogic11 _ _ fact856 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1784 : ¬(Countable (sp19)) :=
  propLogic11 _ _ fact857 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1785 : FirstCountableTopology (sp19) :=
  propLogic13 _ _ fact858 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1786 : BaireSpace (sp19) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1787 : T0Space (sp19) :=
  propLogic13 _ _ fact861 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1788 : TopologyByExample.TDSpace (sp35) :=
  propLogic6 _ _ fact1638 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1789 : Nonempty (sp61) := by
  have h3784 : Nonempty TopologyByExample.HalfDisc := condition542
  let : Nonempty TopologyByExample.HalfDisc := h3784
  have h3783 : Nonempty (sp61) := inferInstance
  exact h3783
private theorem fact1790 : ¬(T1Space (sp35)) :=
  have _h3785 : Nonempty (sp61) := condition1789
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact1791 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h3788 : Nonempty (sp61) := condition1789
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact1792 : ¬(T2Space (sp35)) :=
  have _h3791 : Nonempty (sp61) := condition1789
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact1793 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic18 _ _ fact1642 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact1794 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic18 _ _ fact1643 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact1795 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic18 _ _ fact1644 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact1796 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic18 _ _ fact1645 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact1797 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic18 _ _ fact1646 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact1798 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic18 _ _ fact1647 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact1799 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic18 _ _ fact1648 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact1800 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic18 _ _ fact1649 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact1801 : CompactSpace (sp35) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact1802 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic18 _ _ fact1651 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact1803 : ¬(PrespectralSpace (sp35)) :=
  propLogic18 _ _ fact1652 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact1804 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic6 _ _ fact1653 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact1805 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic18 _ _ fact1654 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact1806 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h3820 : Nonempty (sp61) := condition1789
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1807 : ¬(Finite (sp35)) :=
  propLogic18 _ _ fact1656 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact1808 : ¬(Countable (sp35)) :=
  propLogic18 _ _ fact1657 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact1809 : FirstCountableTopology (sp35) :=
  propLogic6 _ _ fact1658 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact1810 : ¬(SecondCountableTopology (sp35)) :=
  propLogic18 _ _ fact1659 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact1811 : BaireSpace (sp35) :=
  propLogic6 _ _ fact1660 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact1812 : T0Space (sp35) :=
  propLogic6 _ _ fact1661 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact1813 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic11 _ _ fact862 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact1814 : ¬(T1Space (sp11)) :=
  propLogic1 _ _ fact1813 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp11)))
private theorem fact1815 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic11 _ _ fact868 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1816 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic3 _ _ fact1815 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp11)))
private theorem fact1817 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp33)))
private theorem fact1818 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp33)) :=
  have _h3847 : Nonempty (sp56) := condition863
  propLogic14 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp56)))
private theorem fact1819 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic10 _ _ fact1818 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp33)))
private theorem fact1820 : ¬(T2Space (sp11)) :=
  propLogic50 _ _ _ fact1817 fact1819 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact1821 : TopologyByExample.DSpace (sp11) :=
  propLogic13 _ _ fact867 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1822 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic11 _ _ fact869 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1823 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic10 _ _ fact870 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1824 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic115 _ _ _ fact871 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1825 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic11 _ _ fact872 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1826 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic11 _ _ fact873 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1827 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic11 _ _ fact874 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1828 : CompactSpace (sp11) :=
  propLogic13 _ _ fact875 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1829 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic11 _ _ fact876 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1830 : ¬(PrespectralSpace (sp11)) :=
  propLogic11 _ _ fact877 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1831 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic13 _ _ fact878 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1832 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic11 _ _ fact879 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1833 : LocallyPathConnectedSpace (sp11) :=
  propLogic12 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp33)))
private theorem fact1834 : LocallyConnectedSpace (sp11) :=
  propLogic5 _ _ fact1833 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact1835 : TopologicalSpace.SeparableSpace (sp11) :=
  propLogic12 _ («conditional_rule.closed-extension-separable» (X := (sp33)))
private theorem fact1836 : ¬(SecondCountableTopology (sp11)) :=
  propLogic11 _ _ fact884 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1837 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic109 _ _ _ _ fact1834 fact1835 fact1836 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (sp11)))
private theorem fact1838 : ¬(Finite (sp11)) :=
  propLogic11 _ _ fact881 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1839 : ¬(Countable (sp11)) :=
  propLogic11 _ _ fact882 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1840 : FirstCountableTopology (sp11) :=
  propLogic13 _ _ fact883 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1841 : BaireSpace (sp11) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1842 : T0Space (sp11) :=
  propLogic13 _ _ fact886 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1843 : TopologyByExample.TDSpace (sp34) :=
  propLogic13 _ _ fact887 («conditional_rule.closed-extension-t-d» (X := (sp60)))
private theorem fact1844 : TopologyByExample.PathPreconnectedSpace (sp34) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp60)))
private theorem fact1845 : PreconnectedSpace (sp34) :=
  propLogic5 _ _ fact1844 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp34)))
private theorem fact1846 : TopologyByExample.HasIsolatedPoint (sp34) :=
  propLogic12 _ («conditional_rule.closed-extension-isolated-point» (X := (sp60)))
private theorem fact1847 : PreconnectedSpace (sp60) :=
  propLogic12 _ («conditional_rule.open-extension-connected» (X := (sp73)))
private theorem fact1848 : ¬(TotallyDisconnectedSpace (sp73)) :=
  propLogic16 _ _ _ Shared01.fact354 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1849 : ¬(TopologyByExample.HasDispersionPoint (sp60)) :=
  propLogic132 _ _ fact1848 («conditional_rule.open-extension-dispersion-point» (X := (sp73)))
private theorem fact1850 : ¬(CompletelyNormalSpace (sp73)) :=
  propLogic16 _ _ _ Shared01.fact339 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1851 : ¬(CompletelyNormalSpace (sp60)) :=
  propLogic18 _ _ fact1850 («conditional_rule.open-extension-completely-normal» (X := (sp73)))
private theorem fact1852 : ¬(TopologyByExample.BiconnectedSpace (sp60)) :=
  propLogic134 _ _ _ _ fact889 fact1849 fact1851 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp60)) (h1 := h1) (h3 := h3))
private theorem fact1853 : ¬(TopologyByExample.BiconnectedSpace (sp34)) :=
  propLogic135 _ _ _ fact1847 fact1852 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp60)))
private theorem fact1854 : ¬(Subsingleton (sp34)) :=
  propLogic1 _ _ fact1853 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp34)))
private theorem fact1855 : ¬(T1Space (sp34)) :=
  propLogic67 _ _ _ _ fact1845 fact1846 fact1854 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp34)))
private theorem fact1856 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic11 _ _ fact893 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact1857 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic3 _ _ fact1856 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp34)))
private theorem fact1858 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp60)) :=
  have _h3928 : Nonempty (sp73) := condition888
  propLogic14 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp73)))
private theorem fact1859 : ¬(TopologyByExample.ArcConnectedSpace (sp34)) :=
  propLogic10 _ _ fact1858 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp60)))
private theorem fact1860 : ¬(T2Space (sp34)) :=
  propLogic50 _ _ _ fact1844 fact1859 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp34)))
private theorem fact1861 : TopologyByExample.DSpace (sp34) :=
  propLogic13 _ _ fact892 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact1862 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic11 _ _ fact894 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact1863 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic10 _ _ fact895 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact1864 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic115 _ _ _ fact896 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact1865 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic11 _ _ fact897 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact1866 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic11 _ _ fact898 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact1867 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic11 _ _ fact899 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact1868 : CompactSpace (sp34) :=
  propLogic13 _ _ fact900 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact1869 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic11 _ _ fact901 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact1870 : ¬(PrespectralSpace (sp34)) :=
  propLogic11 _ _ fact902 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact1871 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic13 _ _ fact903 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact1872 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic11 _ _ fact904 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact1873 : LocallyPathConnectedSpace (sp34) :=
  propLogic12 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp60)))
private theorem fact1874 : LocallyConnectedSpace (sp34) :=
  propLogic5 _ _ fact1873 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp34)))
private theorem fact1875 : TopologicalSpace.SeparableSpace (sp34) :=
  propLogic12 _ («conditional_rule.closed-extension-separable» (X := (sp60)))
private theorem fact1876 : ¬(SecondCountableTopology (sp34)) :=
  propLogic11 _ _ fact909 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact1877 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic109 _ _ _ _ fact1874 fact1875 fact1876 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (sp34)))
private theorem fact1878 : ¬(Finite (sp34)) :=
  propLogic11 _ _ fact906 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact1879 : ¬(Countable (sp34)) :=
  propLogic11 _ _ fact907 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact1880 : FirstCountableTopology (sp34) :=
  propLogic13 _ _ fact908 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact1881 : BaireSpace (sp34) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact1882 : T0Space (sp34) :=
  propLogic13 _ _ fact911 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact1883 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic18 _ _ fact1710 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1884 : Nonempty (sp67) := by
  have h3980 : Nonempty TopologyByExample.HalfDisc := condition542
  let : Nonempty TopologyByExample.HalfDisc := h3980
  have h3979 : Nonempty (sp67) := inferInstance
  exact h3979
private theorem fact1885 : ¬(T1Space (sp47)) :=
  have _h3981 : Nonempty (sp67) := condition1884
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact1886 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h3984 : Nonempty (sp67) := condition1884
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact1887 : ¬(T2Space (sp47)) :=
  have _h3987 : Nonempty (sp67) := condition1884
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact1888 : TopologyByExample.DSpace (sp47) :=
  propLogic6 _ _ fact1714 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact1889 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic6 _ _ fact1715 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact1890 : TopologyByExample.SoberSpace (sp47) :=
  propLogic6 _ _ fact1716 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact1891 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic18 _ _ fact1717 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact1892 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic18 _ _ fact1718 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact1893 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic18 _ _ fact1719 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact1894 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic18 _ _ fact1720 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact1895 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic18 _ _ fact1721 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact1896 : CompactSpace (sp47) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact1897 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic18 _ _ fact1723 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact1898 : ¬(PrespectralSpace (sp47)) :=
  propLogic18 _ _ fact1724 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact1899 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic6 _ _ fact1725 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact1900 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic18 _ _ fact1726 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact1901 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h4016 : Nonempty (sp67) := condition1884
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1902 : ¬(Finite (sp47)) :=
  propLogic18 _ _ fact1728 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact1903 : ¬(Countable (sp47)) :=
  propLogic18 _ _ fact1729 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact1904 : FirstCountableTopology (sp47) :=
  propLogic6 _ _ fact1730 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact1905 : ¬(SecondCountableTopology (sp47)) :=
  propLogic18 _ _ fact1731 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact1906 : BaireSpace (sp47) :=
  propLogic6 _ _ fact1732 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact1907 : T0Space (sp47) :=
  propLogic6 _ _ fact1733 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact1908 : TopologyByExample.TDSpace (sp71) :=
  propLogic6 _ _ fact462 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1909 : ¬(T1Space (sp71)) :=
  have _h4033 : Nonempty TopologyByExample.HalfDisc := condition542
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1910 : ¬(TopologyByExample.KCSpace (sp71)) :=
  have _h4036 : Nonempty TopologyByExample.HalfDisc := condition542
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1911 : ¬(T2Space (sp71)) :=
  have _h4039 : Nonempty TopologyByExample.HalfDisc := condition542
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1912 : TopologyByExample.DSpace (sp71) :=
  propLogic6 _ _ fact533 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1913 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic6 _ _ fact1338 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1914 : TopologyByExample.SoberSpace (sp71) :=
  propLogic6 _ _ fact477 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1915 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic18 _ _ fact455 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact1916 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic18 _ _ fact463 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1917 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic18 _ _ fact471 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1918 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic18 _ _ fact475 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1919 : ¬(TopologyByExample.CoreCompactSpace (sp71)) :=
  propLogic18 _ _ fact478 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1920 : CompactSpace (sp71) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1921 : ¬(LocallyCompactSpace (sp71)) :=
  propLogic18 _ _ fact474 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1922 : ¬(PrespectralSpace (sp71)) :=
  propLogic18 _ _ fact470 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1923 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic6 _ _ fact731 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1924 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic18 _ _ fact486 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1925 : ¬(ZeroDimensionalSpace (sp71)) :=
  have _h4068 : Nonempty TopologyByExample.HalfDisc := condition542
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1926 : ¬(Finite (sp71)) :=
  propLogic18 _ _ fact489 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1927 : ¬(Countable (sp71)) :=
  propLogic18 _ _ fact493 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1928 : FirstCountableTopology (sp71) :=
  propLogic6 _ _ fact495 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1929 : ¬(SecondCountableTopology (sp71)) :=
  propLogic18 _ _ fact500 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1930 : BaireSpace (sp71) :=
  propLogic6 _ _ fact1282 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1931 : T0Space (sp71) :=
  propLogic6 _ _ fact503 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HalfDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1932 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h4085 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h4086 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h4085
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h4086
  have h4084 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h4085
    let h_nonempty := h4086
    exact (inferInstance))
  exact h4084
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1933 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h4088 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h4088
private theorem fact1934 : ¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4087 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1932
  have _h4089 : Nonempty TopologyByExample.TwoLimitSequence := condition1933
  propLogic27 _ _ _ Shared02.fact1475 («conditional_rule.product-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1935 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := by
  have h4092 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1932
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h4092
  have h4093 : Nonempty TopologyByExample.TwoLimitSequence := condition1933
  let : Nonempty TopologyByExample.TwoLimitSequence := h4093
  have h4091 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := inferInstance
  exact h4091
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1936 : Nonempty TopologyByExample.Gao.Space := by
  have h4095 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h4095
private theorem fact1937 : ¬(TopologyByExample.TDSpace (sp37)) :=
  have _h4094 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1935
  have _h4096 : Nonempty TopologyByExample.Gao.Space := condition1936
  propLogic27 _ _ _ fact1934 («conditional_rule.product-t-d» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1938 : Countable TopologyByExample.Gao.Space := inferInstance
private theorem fact1939 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
private theorem fact1940 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1939 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1941 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic33 _ _ _ fact1938 fact1940 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1942 : ¬(T1Space (sp37)) :=
  have _h4103 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1935
  have _h4104 : Nonempty TopologyByExample.Gao.Space := condition1936
  propLogic31 _ _ _ fact1941 («conditional_rule.product-t1» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1943 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact1944 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
private theorem fact1945 : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h4110 : Nonempty TopologyByExample.Gao.Space := condition1936
  propLogic3 _ _ fact1944 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
private theorem fact1946 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Gao.Space) :=
  propLogic36 _ _ _ fact1943 fact1945 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.Gao.Space)))
private theorem fact1947 : ¬(TopologyByExample.KCSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1946 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact1948 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h4114 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1935
  have _h4115 : Nonempty TopologyByExample.Gao.Space := condition1936
  propLogic92 _ _ _ fact1947 («conditional_rule.product-kc-space-factors» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1949 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact1938 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1950 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic36 _ _ _ fact1949 fact1940 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1951 : ¬(T2Space (sp37)) :=
  have _h4122 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1935
  have _h4123 : Nonempty TopologyByExample.Gao.Space := condition1936
  propLogic31 _ _ _ fact1950 («conditional_rule.product-t2» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1952 : ¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4127 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1932
  have _h4128 : Nonempty TopologyByExample.TwoLimitSequence := condition1933
  propLogic27 _ _ _ Shared02.fact1470 («conditional_rule.product-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1953 : ¬(TopologyByExample.DSpace (sp37)) :=
  have _h4130 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1935
  have _h4131 : Nonempty TopologyByExample.Gao.Space := condition1936
  propLogic27 _ _ _ fact1952 («conditional_rule.product-d-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1954 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  have _h4134 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1935
  have _h4135 : Nonempty TopologyByExample.Gao.Space := condition1936
  propLogic93 _ _ _ _ _ fact1946 («conditional_rule.product-well-filtered-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1955 : ¬(TopologyByExample.SoberSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1946 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact1956 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  have _h4140 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1935
  have _h4141 : Nonempty TopologyByExample.Gao.Space := condition1936
  propLogic31 _ _ _ fact1955 («conditional_rule.product-sober» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1957 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
private theorem fact1958 : ¬(AlexandrovDiscrete TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1957 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1959 : ¬(AlexandrovDiscrete (sp37)) :=
  have _h4146 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1935
  have _h4147 : Nonempty TopologyByExample.Gao.Space := condition1936
  propLogic31 _ _ _ fact1958 («conditional_rule.product-alexandrov» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1960 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4151 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1932
  have _h4152 : Nonempty TopologyByExample.TwoLimitSequence := condition1933
  propLogic93 _ _ _ _ _ Shared02.fact1077 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1961 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  have _h4154 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1935
  have _h4155 : Nonempty TopologyByExample.Gao.Space := condition1936
  propLogic32 _ _ _ _ _ fact1960 («conditional_rule.product-scott-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1962 : ¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4159 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1932
  have _h4160 : Nonempty TopologyByExample.TwoLimitSequence := condition1933
  propLogic27 _ _ _ Shared02.fact1469 («conditional_rule.product-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1963 : ¬(TopologyByExample.BSpace (sp37)) :=
  have _h4162 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1935
  have _h4163 : Nonempty TopologyByExample.Gao.Space := condition1936
  propLogic27 _ _ _ fact1962 («conditional_rule.product-b-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1964 : ¬(TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4167 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1932
  have _h4168 : Nonempty TopologyByExample.TwoLimitSequence := condition1933
  propLogic31 _ _ _ Shared02.fact1047 («conditional_rule.product-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1965 : ¬(TopologyByExample.CSpace (sp37)) :=
  have _h4170 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1935
  have _h4171 : Nonempty TopologyByExample.Gao.Space := condition1936
  propLogic27 _ _ _ fact1964 («conditional_rule.product-c-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1966 : TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic29 _ _ _ Shared03.fact1177 Shared03.fact1181 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1967 : TopologyByExample.CoreCompactSpace TopologyByExample.Gao.Space :=
  propLogic5 _ _ fact1943 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1968 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic29 _ _ _ fact1966 fact1967 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1969 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1939 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1970 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1969 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1971 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1970 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1972 : ¬(CompactSpace (sp37)) :=
  have _h4186 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1935
  have _h4187 : Nonempty TopologyByExample.Gao.Space := condition1936
  propLogic31 _ _ _ fact1971 («conditional_rule.product-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1973 : LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic29 _ _ _ Shared03.fact1176 Shared03.fact1180 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1974 : LocallyCompactSpace (sp37) :=
  propLogic29 _ _ _ fact1973 fact1943 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1975 : ¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4195 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1932
  have _h4196 : Nonempty TopologyByExample.TwoLimitSequence := condition1933
  propLogic27 _ _ _ Shared02.fact1468 («conditional_rule.product-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1976 : ¬(PrespectralSpace (sp37)) :=
  have _h4198 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1935
  have _h4199 : Nonempty TopologyByExample.Gao.Space := condition1936
  propLogic27 _ _ _ fact1975 («conditional_rule.product-compact-open-basis» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1977 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4203 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1932
  have _h4204 : Nonempty TopologyByExample.TwoLimitSequence := condition1933
  propLogic56 _ _ _ _ _ Shared03.fact1070 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1978 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  have _h4206 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1935
  have _h4207 : Nonempty TopologyByExample.Gao.Space := condition1936
  propLogic68 _ _ _ _ _ fact1977 («conditional_rule.product-coherent-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1979 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1971 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1980 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  have _h4212 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1935
  have _h4213 : Nonempty TopologyByExample.Gao.Space := condition1936
  propLogic31 _ _ _ fact1979 («conditional_rule.product-noetherian» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1981 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact1982 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact1981 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1983 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic33 _ _ _ fact1982 fact1957 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1984 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h4220 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1935
  have _h4221 : Nonempty TopologyByExample.Gao.Space := condition1936
  propLogic31 _ _ _ fact1983 («conditional_rule.product-zero-dimensional» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1985 : ¬(Finite TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1958 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Gao.Space)))
private theorem fact1986 : ¬(Finite (sp37)) :=
  have _h4226 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1935
  have _h4227 : Nonempty TopologyByExample.Gao.Space := condition1936
  propLogic31 _ _ _ fact1985 («conditional_rule.product-finite» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1987 : Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic29 _ _ _ Shared03.fact1183 Shared03.fact1074 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1988 : Countable (sp37) :=
  propLogic29 _ _ _ fact1987 fact1938 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1989 : FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic29 _ _ _ Shared01.fact173 Shared02.fact1069 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1990 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
private theorem fact1991 : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogic5 _ _ fact1990 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
private theorem fact1992 : FirstCountableTopology (sp37) :=
  propLogic29 _ _ _ fact1989 fact1991 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1993 : SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic29 _ _ _ Shared01.fact172 Shared03.fact1072 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1994 : SecondCountableTopology (sp37) :=
  propLogic29 _ _ _ fact1993 fact1990 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1995 : ¬(BaireSpace (sp37)) :=
  have _h4244 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1935
  have _h4245 : Nonempty TopologyByExample.Gao.Space := condition1936
  propLogic107 _ _ _ _ _ _ _ fact1945 («conditional_rule.product-baire-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1996 : T0Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic29 _ _ _ Shared03.fact1186 Shared03.fact1087 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1997 : T0Space TopologyByExample.Gao.Space := inferInstance
private theorem fact1998 : T0Space (sp37) :=
  propLogic29 _ _ _ fact1996 fact1997 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
-- 00001100000000000000000: sum(free-ultrafilter-topology, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (48 : Nat).testBit i.val) :=
  Core.mk_realises 48 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_true fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (48 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact23, realises5⟩
-- 11001100000000000000000: sum(telophase, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (51 : Nat).testBit i.val) :=
  Core.mk_realises 51 (dec_true fact24) (dec_true fact25) (dec_false fact26) (dec_false fact27) (dec_true fact28) (dec_true fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (51 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact47, realises7⟩
-- 00001100000010000000000: open-extension(sum(free-ultrafilter-topology, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) := ⟨fact48, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4144 : Nat).testBit i.val) :=
  Core.mk_realises 4144 (dec_false fact48) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_true fact56) (dec_true fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_true fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact75, realises19⟩
-- 10001100000010000000000: open-extension(sum(telophase, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact76, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4145 : Nat).testBit i.val) :=
  Core.mk_realises 4145 (dec_true fact76) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_true fact81) (dec_true fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_true fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4145 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact100, realises20⟩
-- 00001100000000010000000: sum(spec-reals, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (32816 : Nat).testBit i.val) :=
  Core.mk_realises 32816 (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_true fact105) (dec_true fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_true fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact124, realises64⟩
-- 10001100000000010000000: sum(plane, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact125, fact126, fact129, fact134, fact135, fact136, fact137, fact139, fact141, fact143, fact145, fact146, fact147, fact148, fact150, fact152, fact154, fact161, fact163, fact164, fact165, fact166, fact167⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (32817 : Nat).testBit i.val) :=
  Core.mk_realises 32817 (dec_true fact125) (dec_false fact126) (dec_false fact129) (dec_false fact134) (dec_true fact135) (dec_true fact136) (dec_false fact137) (dec_false fact139) (dec_false fact141) (dec_false fact143) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact150) (dec_true fact152) (dec_false fact154) (dec_false fact161) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32817 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact168, realises65⟩
-- 11101100000000010000000: sum(plane, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (32823 : Nat).testBit i.val) :=
  Core.mk_realises 32823 (dec_true fact169) (dec_true fact170) (dec_true fact171) (dec_false fact172) (dec_true fact173) (dec_true fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_true fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32823 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact192, realises67⟩
-- 00001100000010010000000: open-extension(sum(spec-reals, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact193, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (36912 : Nat).testBit i.val) :=
  Core.mk_realises 36912 (dec_false fact193) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_true fact198) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_true fact206) (dec_false fact207) (dec_false fact208) (dec_true fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact217, realises81⟩
-- 10001100000010010000000: open-extension(sum(plane, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact218, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (36913 : Nat).testBit i.val) :=
  Core.mk_realises 36913 (dec_true fact218) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_true fact225) (dec_true fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_true fact233) (dec_false fact234) (dec_false fact235) (dec_true fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact244, realises82⟩
-- 00001100000000000001000: sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (524336 : Nat).testBit i.val) :=
  Core.mk_realises 524336 (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_true fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact268, realises136⟩
-- 10001100000000000001000: sum(poset-two-zeros, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524337 : Nat).testBit i.val) :=
  Core.mk_realises 524337 (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_true fact273) (dec_true fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524337 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact292, realises137⟩
-- 11001100000000000001000: sum(two-limit-sequence, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524339 : Nat).testBit i.val) :=
  Core.mk_realises 524339 (dec_true fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296) (dec_true fact297) (dec_true fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_true fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524339 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact316, realises138⟩
-- 00001100000010000001000: open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact317, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (528432 : Nat).testBit i.val) :=
  Core.mk_realises 528432 (dec_false fact317) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_true fact325) (dec_true fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_true fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact344, realises149⟩
-- 10001100000010000001000: open-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact345, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (528433 : Nat).testBit i.val) :=
  Core.mk_realises 528433 (dec_true fact345) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_true fact350) (dec_true fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_true fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact369, realises150⟩
-- 00001100000000010001000: sum(nat-top-scott, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557104 : Nat).testBit i.val) :=
  Core.mk_realises 557104 (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_true fact374) (dec_true fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_true fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_true fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557104 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact393, realises171⟩
-- 10001100000000010001000: sum(rationals, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (557105 : Nat).testBit i.val) :=
  Core.mk_realises 557105 (dec_true fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_true fact398) (dec_true fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_true fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557105 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact417, realises172⟩
-- 11101100000000010001000: free-ultrafilter-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨Shared01.fact609, Shared01.fact572, Shared01.fact590, Shared00.fact558, Shared01.fact596, Shared01.fact591, Shared01.fact607, Shared00.fact523, Shared00.fact554, Shared00.fact527, Shared00.fact526, Shared01.fact593, Shared01.fact577, Shared01.fact592, Shared00.fact540, Shared00.fact539, Shared00.fact552, Shared00.fact560, Shared00.fact548, Shared01.fact571, Shared01.fact600, Shared01.fact605, Shared01.fact582⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) = (fun i ↦ (557111 : Nat).testBit i.val) :=
  Core.mk_realises 557111 (dec_true Shared01.fact609) (dec_true Shared01.fact572) (dec_true Shared01.fact590) (dec_false Shared00.fact558) (dec_true Shared01.fact596) (dec_true Shared01.fact591) (dec_false Shared01.fact607) (dec_false Shared00.fact523) (dec_false Shared00.fact554) (dec_false Shared00.fact527) (dec_false Shared00.fact526) (dec_false Shared01.fact593) (dec_false Shared01.fact577) (dec_false Shared01.fact592) (dec_false Shared00.fact540) (dec_true Shared00.fact539) (dec_false Shared00.fact552) (dec_false Shared00.fact560) (dec_false Shared00.fact548) (dec_true Shared01.fact571) (dec_false Shared01.fact600) (dec_false Shared01.fact605) (dec_false Shared01.fact582)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, Shared01.fact611, realises174⟩
-- 00001100000010010001000: open-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact418, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (561200 : Nat).testBit i.val) :=
  Core.mk_realises 561200 (dec_false fact418) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_true fact423) (dec_true fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_true fact431) (dec_false fact432) (dec_false fact433) (dec_true fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_true fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact442, realises187⟩
-- 10001100000010010001000: open-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared01.fact610, Shared01.fact613, fact128, fact133, Shared01.fact597, Shared01.fact614, Shared01.fact608, fact138, fact140, fact142, fact144, Shared01.fact594, fact130, Shared01.fact602, fact149, fact151, fact153, fact160, fact162, Shared01.fact595, Shared01.fact601, Shared01.fact606, Shared01.fact583⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (561201 : Nat).testBit i.val) :=
  Core.mk_realises 561201 (dec_true Shared01.fact610) (dec_false Shared01.fact613) (dec_false fact128) (dec_false fact133) (dec_true Shared01.fact597) (dec_true Shared01.fact614) (dec_false Shared01.fact608) (dec_false fact138) (dec_false fact140) (dec_false fact142) (dec_false fact144) (dec_false Shared01.fact594) (dec_true fact130) (dec_false Shared01.fact602) (dec_false fact149) (dec_true fact151) (dec_false fact153) (dec_false fact160) (dec_false fact162) (dec_true Shared01.fact595) (dec_false Shared01.fact601) (dec_false Shared01.fact606) (dec_false Shared01.fact583)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared01.fact612, realises188⟩
-- 00000000000000000000100: sum(half-disc, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact456, fact464, fact472, fact476, fact479, fact482, fact483, fact484, fact485, fact487, fact488, fact490, fact494, fact496, fact501, fact502⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  Core.mk_realises 1048576 (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact456) (dec_false fact464) (dec_false fact472) (dec_false fact476) (dec_false fact479) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact487) (dec_false fact488) (dec_false fact490) (dec_false fact494) (dec_true fact496) (dec_false fact501) (dec_false fact502)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact504, realises211⟩
-- 10000000000000000000100: sum(half-disc, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  Core.mk_realises 1048577 (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_true fact525) (dec_false fact526) (dec_false fact527)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact528, realises212⟩
-- 00001000000000000000100: sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (¬(TopologyByExample.TDSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact529, fact530, fact531, fact532, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact545, fact547, fact549, fact551, fact553, fact555, fact556, fact557, fact559, fact561, fact563, fact564⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  Core.mk_realises 1048592 (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_true fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact545) (dec_false fact547) (dec_false fact549) (dec_false fact551) (dec_false fact553) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact559) (dec_true fact561) (dec_false fact563) (dec_false fact564)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact566, realises213⟩
-- 10001000000000000000100: sum(half-disc, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  Core.mk_realises 1048593 (dec_true fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_true fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_true fact587) (dec_false fact588) (dec_false fact589)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact590, realises214⟩
-- 11001000000000000000100: sum(half-disc, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  Core.mk_realises 1048595 (dec_true fact591) (dec_true fact592) (dec_false fact593) (dec_false fact594) (dec_true fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_true fact611) (dec_false fact612) (dec_false fact613)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact614, realises215⟩
-- 00000000000010000000100: open-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness220 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact615, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises220 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  Core.mk_realises 1052672 (dec_false fact615) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_true fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_true fact636) (dec_false fact637) (dec_false fact638)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact639, realises220⟩
-- 10000000000010000000100: open-extension(sum(half-disc, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness221 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact640, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises221 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  Core.mk_realises 1052673 (dec_true fact640) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_true fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_true fact661) (dec_false fact662) (dec_false fact663)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact664, realises221⟩
-- 00001000000010000000100: open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness222 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact665, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises222 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  Core.mk_realises 1052688 (dec_false fact665) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_true fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_true fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_true fact687) (dec_false fact688) (dec_false fact689)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact690, realises222⟩
-- 10001000000010000000100: open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness223 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact691, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises223 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  Core.mk_realises 1052689 (dec_true fact691) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_true fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_true fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_true fact712) (dec_false fact713) (dec_false fact714)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact715, realises223⟩
-- 00000000000000010000100: sum(half-disc, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness263 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises263 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  Core.mk_realises 1081344 (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_true fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_true fact737) (dec_false fact738) (dec_false fact739)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow263 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact740, realises263⟩
-- 10000000000000010000100: sum(half-disc, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness264 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises264 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  Core.mk_realises 1081345 (dec_true fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_true fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_true fact761) (dec_false fact762) (dec_false fact763)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow264 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact764, realises264⟩
-- 00001000000000010000100: sum(half-disc, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness265 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises265 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  Core.mk_realises 1081360 (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_true fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_true fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_true fact785) (dec_false fact786) (dec_false fact787)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow265 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact788, realises265⟩
-- 10001000000000010000100: sum(half-disc, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness266 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises266 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  Core.mk_realises 1081361 (dec_true fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_true fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_true fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_true fact809) (dec_false fact810) (dec_false fact811)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow266 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact812, realises266⟩
-- 11001000000000010000100: sum(half-disc, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness267 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises267 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  Core.mk_realises 1081363 (dec_true fact813) (dec_true fact814) (dec_false fact815) (dec_false fact816) (dec_true fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_true fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_true fact833) (dec_false fact834) (dec_false fact835)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow267 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)), inferInstance, fact836, realises267⟩
-- 00000000000010010000100: open-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness272 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact837, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises272 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  Core.mk_realises 1085440 (dec_false fact837) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_true fact850) (dec_false fact851) (dec_false fact852) (dec_true fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_true fact858) (dec_false fact859) (dec_false fact860)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow272 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact861, realises272⟩
-- 00001000000010010000100: open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness274 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact862, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises274 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  Core.mk_realises 1085456 (dec_false fact862) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_true fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_true fact875) (dec_false fact876) (dec_false fact877) (dec_true fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_true fact883) (dec_false fact884) (dec_false fact885)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow274 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact886, realises274⟩
-- 10001000000010010000100: open-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness275 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact887, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises275 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  Core.mk_realises 1085457 (dec_true fact887) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_true fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_true fact900) (dec_false fact901) (dec_false fact902) (dec_true fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_true fact908) (dec_false fact909) (dec_false fact910)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow275 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact911, realises275⟩
-- 10001110000101000000001: product(gillman-jerison-lambda, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness532 : (TopologyByExample.TDSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact915, fact918, fact919, fact920, fact922, fact925, fact927, fact930, fact932, fact935, fact936, fact939, fact943, fact944, fact950, fact951, fact953, fact954, fact957, fact960, fact961, fact962, fact966⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises532 : Core.studyRow ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  Core.mk_realises 4204657 (dec_true fact915) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_true fact922) (dec_true fact925) (dec_true fact927) (dec_false fact930) (dec_false fact932) (dec_false fact935) (dec_false fact936) (dec_true fact939) (dec_false fact943) (dec_true fact944) (dec_false fact950) (dec_false fact951) (dec_false fact953) (dec_false fact954) (dec_false fact957) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_true fact966)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow532 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact968, realises532⟩
-- 10001110000101010000001: closed-extension(gillman-jerison-lambda)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness615 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) := ⟨fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises615 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)) = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  Core.mk_realises 4237425 (dec_true fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_true fact973) (dec_true fact974) (dec_true fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_true fact980) (dec_false fact981) (dec_true fact982) (dec_false fact983) (dec_true fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_true fact992)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow615 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)), inferInstance, fact993, realises615⟩
-- 11111110000101010000001: gillman-jerison-lambda
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness616 : (TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda) ∧ (T1Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda) ∧ (T2Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(CompactSpace TopologyByExample.GillmanJerisonLambda)) ∧ (LocallyCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Finite TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Countable TopologyByExample.GillmanJerisonLambda)) ∧ (¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (BaireSpace TopologyByExample.GillmanJerisonLambda) := ⟨fact914, fact913, fact923, fact912, fact921, fact924, fact926, fact929, fact931, fact934, fact933, fact938, fact942, fact937, fact949, fact984, fact952, fact948, fact956, fact959, fact928, fact955, fact965⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises616 : Core.studyRow (TopologyByExample.GillmanJerisonLambda) = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  Core.mk_realises 4237439 (dec_true fact914) (dec_true fact913) (dec_true fact923) (dec_true fact912) (dec_true fact921) (dec_true fact924) (dec_true fact926) (dec_false fact929) (dec_false fact931) (dec_false fact934) (dec_false fact933) (dec_true fact938) (dec_false fact942) (dec_true fact937) (dec_false fact949) (dec_true fact984) (dec_false fact952) (dec_false fact948) (dec_false fact956) (dec_false fact959) (dec_false fact928) (dec_false fact955) (dec_true fact965)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow616 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.GillmanJerisonLambda), inferInstance, fact967, realises616⟩
-- 00001100000000000001001: closed-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness677 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises677 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  Core.mk_realises 4718640 (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_true fact998) (dec_true fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_true fact1013) (dec_false fact1014) (dec_false fact1015) (dec_true fact1016)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow677 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1017, realises677⟩
-- 10001100000000000001001: closed-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness678 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises678 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  Core.mk_realises 4718641 (dec_true fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_true fact1022) (dec_true fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_true fact1037) (dec_false fact1038) (dec_false fact1039) (dec_true fact1040)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow678 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1041, realises678⟩
-- 00001100000010000001001: closed-extension(open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness688 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1042, fact1043, fact1045, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1044, fact1061, fact1068, fact1069, fact1070, fact1066, fact1071, fact1072⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises688 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  Core.mk_realises 4722736 (dec_false fact1042) (dec_false fact1043) (dec_false fact1045) (dec_false fact1049) (dec_true fact1050) (dec_true fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_true fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1044) (dec_false fact1061) (dec_false fact1068) (dec_false fact1069) (dec_true fact1070) (dec_false fact1066) (dec_false fact1071) (dec_true fact1072)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow688 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1073, realises688⟩
-- 10001100000010000001001: closed-extension(open-extension(sum(poset-two-zeros, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness689 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1074, fact1083, fact1085, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1084, fact1101, fact1104, fact1105, fact1075, fact1081, fact1106, fact1107⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises689 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  Core.mk_realises 4722737 (dec_true fact1074) (dec_false fact1083) (dec_false fact1085) (dec_false fact1089) (dec_true fact1090) (dec_true fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_true fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1084) (dec_false fact1101) (dec_false fact1104) (dec_false fact1105) (dec_true fact1075) (dec_false fact1081) (dec_false fact1106) (dec_true fact1107)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow689 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1108, realises689⟩
-- 00001100000000010001001: closed-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness707 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises707 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  Core.mk_realises 4751408 (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_true fact1113) (dec_true fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_true fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_true fact1128) (dec_false fact1129) (dec_false fact1130) (dec_true fact1131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow707 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1132, realises707⟩
-- 10001100000000010001001: closed-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness708 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨fact1133, fact1139, fact1141, fact1143, fact1144, fact1145, fact1142, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1160, fact1137, fact1161, fact1162, fact1159, fact1163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises708 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  Core.mk_realises 4751409 (dec_true fact1133) (dec_false fact1139) (dec_false fact1141) (dec_false fact1143) (dec_true fact1144) (dec_true fact1145) (dec_false fact1142) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_true fact1154) (dec_false fact1155) (dec_false fact1160) (dec_false fact1137) (dec_true fact1161) (dec_false fact1162) (dec_false fact1159) (dec_true fact1163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow708 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact1164, realises708⟩
-- 00001100000010010001001: closed-extension(open-extension(sum(nat-top-scott, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness720 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1165, fact1166, fact1168, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1192, fact1193, fact1194, fact1190, fact1195, fact1196⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises720 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  Core.mk_realises 4755504 (dec_false fact1165) (dec_false fact1166) (dec_false fact1168) (dec_false fact1172) (dec_true fact1173) (dec_true fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_true fact1181) (dec_false fact1182) (dec_false fact1183) (dec_true fact1184) (dec_false fact1185) (dec_false fact1192) (dec_false fact1193) (dec_true fact1194) (dec_false fact1190) (dec_false fact1195) (dec_true fact1196)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow720 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1197, realises720⟩
-- 10001100000010010001001: closed-extension(open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness721 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1198, fact1207, fact1209, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1231, fact1232, fact1199, fact1205, fact1233, fact1234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises721 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  Core.mk_realises 4755505 (dec_true fact1198) (dec_false fact1207) (dec_false fact1209) (dec_false fact1215) (dec_true fact1216) (dec_true fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_true fact1224) (dec_false fact1225) (dec_false fact1226) (dec_true fact1227) (dec_false fact1228) (dec_false fact1231) (dec_false fact1232) (dec_true fact1199) (dec_false fact1205) (dec_false fact1233) (dec_true fact1234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow721 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1235, realises721⟩
-- 00000000000000000000101: closed-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness741 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises741 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  Core.mk_realises 5242880 (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1256) (dec_false fact1257) (dec_true fact1258)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow741 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1259, realises741⟩
-- 10000000000000000000101: sum(half-disc, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness742 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1283⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises742 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  Core.mk_realises 5242881 (dec_true fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_false fact1281) (dec_true fact1283)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow742 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1284, realises742⟩
-- 00001000000000000000101: closed-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness743 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises743 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  Core.mk_realises 5242896 (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_true fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_true fact1305) (dec_false fact1306) (dec_true fact1307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow743 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1308, realises743⟩
-- 10001000000000000000101: closed-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness744 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises744 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  Core.mk_realises 5242897 (dec_true fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_true fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_true fact1329) (dec_false fact1330) (dec_true fact1331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow744 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1332, realises744⟩
-- 00001110000000000000101: sum(half-disc, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness745 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1333, fact1334, fact1335, fact1336, fact1337, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises745 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  Core.mk_realises 5242992 (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_true fact1337) (dec_true fact1339) (dec_true fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_true fact1354) (dec_false fact1355) (dec_true fact1356)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow745 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1357, realises745⟩
-- 10001110000000000000101: product(half-disc, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness746 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises746 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  Core.mk_realises 5242993 (dec_true fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_true fact1362) (dec_true fact1363) (dec_true fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_true fact1378) (dec_false fact1379) (dec_true fact1380)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow746 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1381, realises746⟩
-- 11001110000000000000101: product(half-disc, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness747 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1382, fact1383, fact1384, fact1385, fact534, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact544, fact546, fact548, fact550, fact552, fact554, fact1392, fact1393, fact558, fact560, fact562, fact1394⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises747 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  Core.mk_realises 5242995 (dec_true fact1382) (dec_true fact1383) (dec_false fact1384) (dec_false fact1385) (dec_true fact534) (dec_true fact1386) (dec_true fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact544) (dec_false fact546) (dec_false fact548) (dec_false fact550) (dec_false fact552) (dec_false fact554) (dec_false fact1392) (dec_false fact1393) (dec_false fact558) (dec_true fact560) (dec_false fact562) (dec_true fact1394)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow747 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact565, realises747⟩
-- 00000000000010000000101: closed-extension(open-extension(sum(half-disc, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness749 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1395, fact1397, fact1399, fact1403, fact1396, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1398, fact1414, fact1419, fact1420, fact1421, fact1422, fact1418, fact1423⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises749 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  Core.mk_realises 5246976 (dec_false fact1395) (dec_false fact1397) (dec_false fact1399) (dec_false fact1403) (dec_false fact1396) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_true fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1398) (dec_false fact1414) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_true fact1422) (dec_false fact1418) (dec_true fact1423)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow749 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1424, realises749⟩
-- 10000000000010000000101: open-extension(sum(half-disc, product(closed-ray-omega-one, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness750 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1425, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises750 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  Core.mk_realises 5246977 (dec_true fact1425) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_true fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_true fact1446) (dec_false fact1447) (dec_true fact1448)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow750 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1449, realises750⟩
-- 00001000000010000000101: closed-extension(open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness751 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1450, fact1451, fact1453, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1452, fact1469, fact1474, fact1475, fact1476, fact1477, fact1473, fact1478⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises751 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  Core.mk_realises 5246992 (dec_false fact1450) (dec_false fact1451) (dec_false fact1453) (dec_false fact1457) (dec_true fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_true fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1452) (dec_false fact1469) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_true fact1477) (dec_false fact1473) (dec_true fact1478)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow751 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1479, realises751⟩
-- 10001000000010000000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness752 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1480, fact1498, fact1500, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1499, fact1515, fact1520, fact1521, fact1522, fact1523, fact1519, fact1524⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises752 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  Core.mk_realises 5246993 (dec_true fact1480) (dec_false fact1498) (dec_false fact1500) (dec_false fact1503) (dec_true fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_true fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1499) (dec_false fact1515) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_true fact1523) (dec_false fact1519) (dec_true fact1524)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow752 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1525, realises752⟩
-- 00001110000010000000101: open-extension(sum(half-disc, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness753 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1526, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises753 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  Core.mk_realises 5247088 (dec_false fact1526) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_true fact1531) (dec_true fact1532) (dec_true fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_true fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_true fact1547) (dec_false fact1548) (dec_true fact1549)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow753 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1550, realises753⟩
-- 10001110000010000000101: open-extension(product(half-disc, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness754 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises754 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  Core.mk_realises 5247089 (dec_true fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_true fact1555) (dec_true fact1556) (dec_true fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_true fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_true fact1571) (dec_false fact1572) (dec_true fact1573)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow754 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1574, realises754⟩
-- 10001000000111000000101: closed-extension(sum(helly-space, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness771 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1575, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises771 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  Core.mk_realises 5257233 (dec_true fact1575) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_true fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_true fact1597) (dec_false fact1598) (dec_true fact1599)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow771 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1600, realises771⟩
-- 11001110000111000000101: product(helly-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness774 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1601, fact1602, fact1603, fact1604, Shared00.fact853, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, Shared00.fact846, Shared00.fact828, Shared00.fact858, Shared00.fact838, Shared00.fact825, Shared00.fact860, fact1611, fact1612, Shared00.fact848, Shared00.fact857, Shared00.fact863, fact1613⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises774 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  Core.mk_realises 5257331 (dec_true fact1601) (dec_true fact1602) (dec_false fact1603) (dec_false fact1604) (dec_true Shared00.fact853) (dec_true fact1605) (dec_true fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_true Shared00.fact846) (dec_true Shared00.fact828) (dec_true Shared00.fact858) (dec_false Shared00.fact838) (dec_false Shared00.fact825) (dec_false Shared00.fact860) (dec_false fact1611) (dec_false fact1612) (dec_false Shared00.fact848) (dec_true Shared00.fact857) (dec_false Shared00.fact863) (dec_true fact1613)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow774 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared00.fact866, realises774⟩
-- 00000000000000010000101: closed-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness810 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises810 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  Core.mk_realises 5275648 (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_true fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_true fact1634) (dec_false fact1635) (dec_true fact1636)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow810 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1637, realises810⟩
-- 10000000000000010000101: sum(half-disc, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness811 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises811 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  Core.mk_realises 5275649 (dec_true fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_true fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_true fact1658) (dec_false fact1659) (dec_true fact1660)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow811 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1661, realises811⟩
-- 00001000000000010000101: closed-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness812 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises812 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  Core.mk_realises 5275664 (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_true fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_true fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_true fact1682) (dec_false fact1683) (dec_true fact1684)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow812 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1685, realises812⟩
-- 10001000000000010000101: closed-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness813 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises813 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  Core.mk_realises 5275665 (dec_true fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_true fact1690) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_true fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_true fact1706) (dec_false fact1707) (dec_true fact1708)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow813 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1709, realises813⟩
-- 00001110000000010000101: sum(half-disc, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness814 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises814 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  Core.mk_realises 5275760 (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_true fact1714) (dec_true fact1715) (dec_true fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_true fact1725) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_false fact1729) (dec_true fact1730) (dec_false fact1731) (dec_true fact1732)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow814 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1733, realises814⟩
-- 10001110000000010000101: closed-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness815 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) := ⟨fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises815 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  Core.mk_realises 5275761 (dec_true fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_true fact1738) (dec_true fact1739) (dec_true fact1740) (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_true fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_true fact1754) (dec_false fact1755) (dec_true fact1756)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow815 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)), inferInstance, fact1757, realises815⟩
-- 11111110000000010000101: half-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness816 : (TopologyByExample.TDSpace TopologyByExample.HalfDisc) ∧ (T1Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.KCSpace TopologyByExample.HalfDisc) ∧ (T2Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.DSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.SoberSpace TopologyByExample.HalfDisc) ∧ (¬(AlexandrovDiscrete TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(CompactSpace TopologyByExample.HalfDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(PrespectralSpace TopologyByExample.HalfDisc)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HalfDisc) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HalfDisc)) ∧ (¬(Finite TopologyByExample.HalfDisc)) ∧ (¬(Countable TopologyByExample.HalfDisc)) ∧ (FirstCountableTopology TopologyByExample.HalfDisc) ∧ (¬(SecondCountableTopology TopologyByExample.HalfDisc)) ∧ (BaireSpace TopologyByExample.HalfDisc) := ⟨fact462, fact461, fact465, fact460, fact533, fact1338, fact477, fact455, fact463, fact471, fact475, fact478, fact481, fact474, fact470, fact731, fact486, fact469, fact489, fact493, fact495, fact500, fact1282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises816 : Core.studyRow (TopologyByExample.HalfDisc) = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  Core.mk_realises 5275775 (dec_true fact462) (dec_true fact461) (dec_true fact465) (dec_true fact460) (dec_true fact533) (dec_true fact1338) (dec_true fact477) (dec_false fact455) (dec_false fact463) (dec_false fact471) (dec_false fact475) (dec_false fact478) (dec_false fact481) (dec_false fact474) (dec_false fact470) (dec_true fact731) (dec_false fact486) (dec_false fact469) (dec_false fact489) (dec_false fact493) (dec_true fact495) (dec_false fact500) (dec_true fact1282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow816 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HalfDisc), inferInstance, fact503, realises816⟩
-- 00000000000010010000101: closed-extension(open-extension(sum(half-disc, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness818 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1758, fact1760, fact1762, fact1766, fact1759, fact1761, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1782, fact1783, fact1784, fact1785, fact1781, fact1786⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises818 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  Core.mk_realises 5279744 (dec_false fact1758) (dec_false fact1760) (dec_false fact1762) (dec_false fact1766) (dec_false fact1759) (dec_false fact1761) (dec_false fact1767) (dec_false fact1768) (dec_false fact1769) (dec_false fact1770) (dec_false fact1771) (dec_false fact1772) (dec_true fact1773) (dec_false fact1774) (dec_false fact1775) (dec_true fact1776) (dec_false fact1777) (dec_false fact1782) (dec_false fact1783) (dec_false fact1784) (dec_true fact1785) (dec_false fact1781) (dec_true fact1786)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow818 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1787, realises818⟩
-- 10000000000010010000101: open-extension(sum(half-disc, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness819 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1788, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises819 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  Core.mk_realises 5279745 (dec_true fact1788) (dec_false fact1790) (dec_false fact1791) (dec_false fact1792) (dec_false fact1793) (dec_false fact1794) (dec_false fact1795) (dec_false fact1796) (dec_false fact1797) (dec_false fact1798) (dec_false fact1799) (dec_false fact1800) (dec_true fact1801) (dec_false fact1802) (dec_false fact1803) (dec_true fact1804) (dec_false fact1805) (dec_false fact1806) (dec_false fact1807) (dec_false fact1808) (dec_true fact1809) (dec_false fact1810) (dec_true fact1811)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow819 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1812, realises819⟩
-- 00001000000010010000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness820 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1813, fact1814, fact1816, fact1820, fact1821, fact1815, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1837, fact1838, fact1839, fact1840, fact1836, fact1841⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises820 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  Core.mk_realises 5279760 (dec_false fact1813) (dec_false fact1814) (dec_false fact1816) (dec_false fact1820) (dec_true fact1821) (dec_false fact1815) (dec_false fact1822) (dec_false fact1823) (dec_false fact1824) (dec_false fact1825) (dec_false fact1826) (dec_false fact1827) (dec_true fact1828) (dec_false fact1829) (dec_false fact1830) (dec_true fact1831) (dec_false fact1832) (dec_false fact1837) (dec_false fact1838) (dec_false fact1839) (dec_true fact1840) (dec_false fact1836) (dec_true fact1841)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow820 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1842, realises820⟩
-- 10001000000010010000101: closed-extension(open-extension(sum(half-disc, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness821 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1843, fact1855, fact1857, fact1860, fact1861, fact1856, fact1862, fact1863, fact1864, fact1865, fact1866, fact1867, fact1868, fact1869, fact1870, fact1871, fact1872, fact1877, fact1878, fact1879, fact1880, fact1876, fact1881⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises821 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  Core.mk_realises 5279761 (dec_true fact1843) (dec_false fact1855) (dec_false fact1857) (dec_false fact1860) (dec_true fact1861) (dec_false fact1856) (dec_false fact1862) (dec_false fact1863) (dec_false fact1864) (dec_false fact1865) (dec_false fact1866) (dec_false fact1867) (dec_true fact1868) (dec_false fact1869) (dec_false fact1870) (dec_true fact1871) (dec_false fact1872) (dec_false fact1877) (dec_false fact1878) (dec_false fact1879) (dec_true fact1880) (dec_false fact1876) (dec_true fact1881)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow821 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1882, realises821⟩
-- 00001110000010010000101: open-extension(sum(half-disc, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness822 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1883, fact1885, fact1886, fact1887, fact1888, fact1889, fact1890, fact1891, fact1892, fact1893, fact1894, fact1895, fact1896, fact1897, fact1898, fact1899, fact1900, fact1901, fact1902, fact1903, fact1904, fact1905, fact1906⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises822 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  Core.mk_realises 5279856 (dec_false fact1883) (dec_false fact1885) (dec_false fact1886) (dec_false fact1887) (dec_true fact1888) (dec_true fact1889) (dec_true fact1890) (dec_false fact1891) (dec_false fact1892) (dec_false fact1893) (dec_false fact1894) (dec_false fact1895) (dec_true fact1896) (dec_false fact1897) (dec_false fact1898) (dec_true fact1899) (dec_false fact1900) (dec_false fact1901) (dec_false fact1902) (dec_false fact1903) (dec_true fact1904) (dec_false fact1905) (dec_true fact1906)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow822 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1907, realises822⟩
-- 10001110000010010000101: open-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness823 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) := ⟨fact1908, fact1909, fact1910, fact1911, fact1912, fact1913, fact1914, fact1915, fact1916, fact1917, fact1918, fact1919, fact1920, fact1921, fact1922, fact1923, fact1924, fact1925, fact1926, fact1927, fact1928, fact1929, fact1930⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises823 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  Core.mk_realises 5279857 (dec_true fact1908) (dec_false fact1909) (dec_false fact1910) (dec_false fact1911) (dec_true fact1912) (dec_true fact1913) (dec_true fact1914) (dec_false fact1915) (dec_false fact1916) (dec_false fact1917) (dec_false fact1918) (dec_false fact1919) (dec_true fact1920) (dec_false fact1921) (dec_false fact1922) (dec_true fact1923) (dec_false fact1924) (dec_false fact1925) (dec_false fact1926) (dec_false fact1927) (dec_true fact1928) (dec_false fact1929) (dec_true fact1930)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow823 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)), inferInstance, fact1931, realises823⟩
-- 11111110000111010000101: helly-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness843 : (TopologyByExample.TDSpace TopologyByExample.Helly.Space) ∧ (T1Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.Helly.Space) ∧ (T2Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.DSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.Helly.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space) ∧ (CompactSpace TopologyByExample.Helly.Space) ∧ (LocallyCompactSpace TopologyByExample.Helly.Space) ∧ (¬(PrespectralSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Helly.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Helly.Space)) ∧ (¬(Finite TopologyByExample.Helly.Space)) ∧ (¬(Countable TopologyByExample.Helly.Space)) ∧ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (¬(SecondCountableTopology TopologyByExample.Helly.Space)) ∧ (BaireSpace TopologyByExample.Helly.Space) := ⟨Shared02.fact292, Shared02.fact285, Shared02.fact300, Shared02.fact284, Shared02.fact311, Shared02.fact320, Shared02.fact318, Shared02.fact291, Shared02.fact317, Shared02.fact294, Shared02.fact293, Shared02.fact310, Shared02.fact295, Shared02.fact309, Shared02.fact308, Shared02.fact301, Shared02.fact316, Shared02.fact307, Shared02.fact313, Shared02.fact289, Shared02.fact314, Shared02.fact312, Shared02.fact299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises843 : Core.studyRow (TopologyByExample.Helly.Space) = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  Core.mk_realises 5290111 (dec_true Shared02.fact292) (dec_true Shared02.fact285) (dec_true Shared02.fact300) (dec_true Shared02.fact284) (dec_true Shared02.fact311) (dec_true Shared02.fact320) (dec_true Shared02.fact318) (dec_false Shared02.fact291) (dec_false Shared02.fact317) (dec_false Shared02.fact294) (dec_false Shared02.fact293) (dec_true Shared02.fact310) (dec_true Shared02.fact295) (dec_true Shared02.fact309) (dec_false Shared02.fact308) (dec_true Shared02.fact301) (dec_false Shared02.fact316) (dec_false Shared02.fact307) (dec_false Shared02.fact313) (dec_false Shared02.fact289) (dec_true Shared02.fact314) (dec_false Shared02.fact312) (dec_true Shared02.fact299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow843 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Helly.Space), inferInstance, Shared02.fact319, realises843⟩
-- 00000000000101000001110: product(product(right-order-rational-unit-interval, two-limit-sequence), gao-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1123 : (¬(TopologyByExample.TDSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T1Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T2Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(CompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (LocallyCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(PrespectralSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CoherentSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(Finite (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (Countable (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (FirstCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (SecondCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(BaireSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) := ⟨fact1937, fact1942, fact1948, fact1951, fact1953, fact1954, fact1956, fact1959, fact1961, fact1963, fact1965, fact1968, fact1972, fact1974, fact1976, fact1978, fact1980, fact1984, fact1986, fact1988, fact1992, fact1994, fact1995⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1123 : Core.studyRow (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  Core.mk_realises 3680256 (dec_false fact1937) (dec_false fact1942) (dec_false fact1948) (dec_false fact1951) (dec_false fact1953) (dec_false fact1954) (dec_false fact1956) (dec_false fact1959) (dec_false fact1961) (dec_false fact1963) (dec_false fact1965) (dec_true fact1968) (dec_false fact1972) (dec_true fact1974) (dec_false fact1976) (dec_false fact1978) (dec_false fact1980) (dec_false fact1984) (dec_false fact1986) (dec_true fact1988) (dec_true fact1992) (dec_true fact1994) (dec_false fact1995)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)), inferInstance, fact1998, realises1123⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
