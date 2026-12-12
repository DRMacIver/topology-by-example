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
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp10 := TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp12 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp14 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp15 := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp16 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp17 := ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp23 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp24 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp26 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp29 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp31 := (TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp33 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp35 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp36 := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)
private noncomputable abbrev sp37 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp38 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp39 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp40 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp41 := (ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp42 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp43 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp44 := (TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp45 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp46 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp47 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp48 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp49 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp50 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp51 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp52 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp53 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp54 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp55 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp56 := (TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp57 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp58 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp59 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp60 := (TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp61 := (TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp62 := (TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp63 := TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)
private noncomputable abbrev sp64 := (TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp65 := (ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp66 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp67 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp68 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp69 := TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp70 := TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp71 := (TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp72 := (TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic43 _ _ _ Shared02.fact1069 («conditional_rule.sum-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact1 : ¬(T1Space (sp23)) :=
  propLogic43 _ _ _ Shared02.fact1071 («conditional_rule.sum-t1» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic43 _ _ _ Shared02.fact1066 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact3 : ¬(T2Space (sp23)) :=
  propLogic41 _ _ _ Shared00.fact424 («conditional_rule.sum-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact4 : TopologyByExample.DSpace (sp23) :=
  propLogic45 _ _ _ Shared03.fact1193 Shared02.fact1063 («conditional_rule.sum-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic45 _ _ _ Shared03.fact1189 Shared02.fact1075 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1209 («conditional_rule.sum-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1163 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1205 («conditional_rule.sum-scott» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1167 («conditional_rule.sum-b-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1166 («conditional_rule.sum-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1190 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact12 : ¬(CompactSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1174 («conditional_rule.sum-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1165 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1187 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic43 _ _ _ Shared02.fact1059 («conditional_rule.sum-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1202 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic41 _ _ _ Shared00.fact426 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact18 : ¬(Finite (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1195 («conditional_rule.sum-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact19 : ¬(Countable (sp23)) :=
  propLogic43 _ _ _ Shared02.fact1061 («conditional_rule.sum-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1199 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact22 : ¬(BaireSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1178 («conditional_rule.sum-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact23 : T0Space (sp23) :=
  propLogic45 _ _ _ Shared03.fact1212 Shared02.fact1070 («conditional_rule.sum-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp53) :=
  propLogic64 _ _ _ Shared03.fact1028 Shared03.fact1204 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact25 : T1Space (sp53) :=
  propLogic64 _ _ _ Shared03.fact1027 Shared03.fact1160 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic28 _ _ _ Shared01.fact1545 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact27 : ¬(T2Space (sp53)) :=
  propLogic38 _ _ _ Shared00.fact424 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact28 : TopologyByExample.DSpace (sp53) :=
  propLogic64 _ _ _ Shared03.fact1040 Shared03.fact1193 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact29 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic64 _ _ _ Shared03.fact1062 Shared03.fact1189 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic38 _ _ _ Shared03.fact1209 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic38 _ _ _ Shared03.fact1163 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic38 _ _ _ Shared03.fact1205 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic38 _ _ _ Shared03.fact1167 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic38 _ _ _ Shared03.fact1166 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic38 _ _ _ Shared03.fact1190 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact36 : ¬(CompactSpace (sp53)) :=
  propLogic38 _ _ _ Shared03.fact1174 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact37 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic38 _ _ _ Shared03.fact1165 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact38 : ¬(PrespectralSpace (sp53)) :=
  propLogic38 _ _ _ Shared03.fact1187 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic28 _ _ _ Shared03.fact1032 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic38 _ _ _ Shared03.fact1202 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic38 _ _ _ Shared00.fact426 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact42 : ¬(Finite (sp53)) :=
  propLogic38 _ _ _ Shared03.fact1195 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact43 : ¬(Countable (sp53)) :=
  propLogic28 _ _ _ Shared02.fact1027 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact44 : ¬(FirstCountableTopology (sp53)) :=
  propLogic38 _ _ _ Shared03.fact1199 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact45 : ¬(SecondCountableTopology (sp53)) :=
  propLogic38 _ _ _ Shared03.fact1207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact46 : ¬(BaireSpace (sp53)) :=
  propLogic38 _ _ _ Shared03.fact1178 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact47 : T0Space (sp53) :=
  propLogic64 _ _ _ Shared03.fact1056 Shared03.fact1212 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact48 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic31 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp23)))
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
private theorem condition52 : Nonempty (sp23) := by
  have h106 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := condition51
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := h106
  have h100 : Nonempty (sp23) := inferInstance
  exact h100
private theorem fact53 : ¬(T1Space (sp10)) :=
  have _h107 : Nonempty (sp23) := condition52
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp23)))
private theorem fact54 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h110 : Nonempty (sp23) := condition52
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp23)))
private theorem fact55 : ¬(T2Space (sp10)) :=
  have _h113 : Nonempty (sp23) := condition52
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp23)))
private theorem fact56 : TopologyByExample.DSpace (sp10) :=
  propLogic33 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp23)))
private theorem fact57 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic33 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp23)))
private theorem fact58 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic31 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp23)))
private theorem fact59 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic31 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp23)))
private theorem fact60 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic31 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp23)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic31 _ _ fact9 («conditional_rule.open-extension-b-space» (X := (sp23)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic31 _ _ fact10 («conditional_rule.open-extension-c-space» (X := (sp23)))
private theorem fact63 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic31 _ _ fact11 («conditional_rule.open-extension-core-compact» (X := (sp23)))
private theorem fact64 : CompactSpace (sp10) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp23)))
private theorem fact65 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic31 _ _ fact13 («conditional_rule.open-extension-locally-compact» (X := (sp23)))
private theorem fact66 : ¬(PrespectralSpace (sp10)) :=
  propLogic31 _ _ fact14 («conditional_rule.open-extension-compact-open-basis» (X := (sp23)))
private theorem fact67 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic31 _ _ fact15 («conditional_rule.open-extension-coherent» (X := (sp23)))
private theorem fact68 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic31 _ _ fact16 («conditional_rule.open-extension-noetherian» (X := (sp23)))
private theorem fact69 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h142 : Nonempty (sp23) := condition52
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact70 : ¬(Finite (sp10)) :=
  propLogic31 _ _ fact18 («conditional_rule.open-extension-finite» (X := (sp23)))
private theorem fact71 : ¬(Countable (sp10)) :=
  propLogic31 _ _ fact19 («conditional_rule.open-extension-countable» (X := (sp23)))
private theorem fact72 : ¬(FirstCountableTopology (sp10)) :=
  propLogic31 _ _ fact20 («conditional_rule.open-extension-first-countable» (X := (sp23)))
private theorem fact73 : ¬(SecondCountableTopology (sp10)) :=
  propLogic31 _ _ fact21 («conditional_rule.open-extension-second-countable» (X := (sp23)))
private theorem fact74 : ¬(BaireSpace (sp10)) :=
  propLogic31 _ _ fact22 («conditional_rule.open-extension-baire» (X := (sp23)))
private theorem fact75 : T0Space (sp10) :=
  propLogic33 _ _ fact23 («conditional_rule.open-extension-t0» (X := (sp23)))
private theorem fact76 : TopologyByExample.TDSpace (sp30) :=
  propLogic33 _ _ fact24 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition77 : Nonempty (sp53) := by
  have h160 : Nonempty TopologyByExample.Telophase := condition49
  let : Nonempty TopologyByExample.Telophase := h160
  have h159 : Nonempty (sp53) := inferInstance
  exact h159
private theorem fact78 : ¬(T1Space (sp30)) :=
  have _h161 : Nonempty (sp53) := condition77
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact79 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h164 : Nonempty (sp53) := condition77
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact80 : ¬(T2Space (sp30)) :=
  have _h167 : Nonempty (sp53) := condition77
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact81 : TopologyByExample.DSpace (sp30) :=
  propLogic33 _ _ fact28 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact82 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic33 _ _ fact29 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact83 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic31 _ _ fact30 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact84 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic31 _ _ fact31 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact85 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic31 _ _ fact32 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact86 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic31 _ _ fact33 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact87 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic31 _ _ fact34 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact88 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic31 _ _ fact35 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact89 : CompactSpace (sp30) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact90 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic31 _ _ fact37 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact91 : ¬(PrespectralSpace (sp30)) :=
  propLogic31 _ _ fact38 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact92 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic31 _ _ fact39 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact93 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic31 _ _ fact40 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact94 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h196 : Nonempty (sp53) := condition77
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact95 : ¬(Finite (sp30)) :=
  propLogic31 _ _ fact42 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact96 : ¬(Countable (sp30)) :=
  propLogic31 _ _ fact43 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact97 : ¬(FirstCountableTopology (sp30)) :=
  propLogic31 _ _ fact44 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact98 : ¬(SecondCountableTopology (sp30)) :=
  propLogic31 _ _ fact45 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact99 : ¬(BaireSpace (sp30)) :=
  propLogic31 _ _ fact46 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact100 : T0Space (sp30) :=
  propLogic33 _ _ fact47 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact101 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact877 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact102 : ¬(T1Space (sp51)) :=
  propLogic28 _ _ _ Shared03.fact880 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact103 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic28 _ _ _ Shared02.fact1065 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact104 : ¬(T2Space (sp51)) :=
  propLogic38 _ _ _ Shared00.fact424 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact105 : TopologyByExample.DSpace (sp51) :=
  propLogic64 _ _ _ Shared03.fact862 Shared03.fact1193 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact106 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic64 _ _ _ Shared03.fact861 Shared03.fact1189 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact107 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic38 _ _ _ Shared03.fact1209 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact108 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic38 _ _ _ Shared03.fact1163 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact109 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic38 _ _ _ Shared03.fact1205 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact110 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic38 _ _ _ Shared03.fact1167 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact111 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic38 _ _ _ Shared03.fact1166 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact112 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic38 _ _ _ Shared03.fact1190 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact113 : ¬(CompactSpace (sp51)) :=
  propLogic38 _ _ _ Shared03.fact1174 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact114 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic38 _ _ _ Shared03.fact1165 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact115 : ¬(PrespectralSpace (sp51)) :=
  propLogic38 _ _ _ Shared03.fact1187 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact116 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic64 _ _ _ Shared00.fact975 Shared03.fact1184 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact117 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic38 _ _ _ Shared03.fact1202 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact118 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic38 _ _ _ Shared00.fact426 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact119 : ¬(Finite (sp51)) :=
  propLogic38 _ _ _ Shared03.fact1195 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact120 : ¬(Countable (sp51)) :=
  propLogic28 _ _ _ Shared03.fact857 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact121 : ¬(FirstCountableTopology (sp51)) :=
  propLogic38 _ _ _ Shared03.fact1199 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact122 : ¬(SecondCountableTopology (sp51)) :=
  propLogic38 _ _ _ Shared03.fact1207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact123 : ¬(BaireSpace (sp51)) :=
  propLogic38 _ _ _ Shared03.fact1178 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact124 : T0Space (sp51) :=
  propLogic64 _ _ _ Shared03.fact859 Shared03.fact1212 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact125 : TopologyByExample.TDSpace (sp37) :=
  propLogic32 _ _ _ Shared02.fact792 Shared02.fact620 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact126 : ¬(T1Space (sp37)) :=
  propLogic29 _ _ _ Shared02.fact599 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact127 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic29 _ _ _ Shared02.fact601 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact128 : ¬(T2Space (sp37)) :=
  propLogic29 _ _ _ Shared02.fact622 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact129 : TopologyByExample.DSpace (sp37) :=
  propLogic32 _ _ _ Shared02.fact778 Shared02.fact590 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact130 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic32 _ _ _ Shared02.fact796 Shared02.fact623 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact131 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic29 _ _ _ Shared02.fact619 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact132 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic29 _ _ _ Shared02.fact556 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact133 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic29 _ _ _ Shared02.fact616 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact134 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic29 _ _ _ Shared02.fact560 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact135 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic29 _ _ _ Shared02.fact572 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact136 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic29 _ _ _ Shared02.fact587 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact137 : ¬(CompactSpace (sp37)) :=
  propLogic35 _ _ _ Shared02.fact770 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact138 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic29 _ _ _ Shared02.fact602 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact139 : ¬(PrespectralSpace (sp37)) :=
  propLogic29 _ _ _ Shared02.fact579 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact140 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic32 _ _ _ Shared02.fact769 Shared02.fact576 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact141 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic29 _ _ _ Shared02.fact609 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact142 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic29 _ _ _ Shared02.fact624 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact143 : ¬(Finite (sp37)) :=
  propLogic29 _ _ _ Shared02.fact592 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact144 : ¬(Countable (sp37)) :=
  propLogic35 _ _ _ Shared02.fact776 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact145 : ¬(FirstCountableTopology (sp37)) :=
  propLogic29 _ _ _ Shared02.fact596 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact146 : ¬(SecondCountableTopology (sp37)) :=
  propLogic29 _ _ _ Shared02.fact618 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact147 : ¬(BaireSpace (sp37)) :=
  propLogic29 _ _ _ Shared02.fact571 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact148 : T0Space (sp37) :=
  propLogic32 _ _ _ Shared02.fact794 Shared02.fact621 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact149 : TopologyByExample.TDSpace (sp65) :=
  propLogic32 _ _ _ Shared02.fact792 Shared03.fact1204 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact150 : T1Space (sp65) :=
  propLogic32 _ _ _ Shared02.fact795 Shared03.fact1160 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact151 : TopologyByExample.KCSpace (sp65) :=
  propLogic32 _ _ _ Shared02.fact768 Shared03.fact1183 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact152 : ¬(T2Space (sp65)) :=
  propLogic29 _ _ _ Shared00.fact424 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact153 : TopologyByExample.DSpace (sp65) :=
  propLogic32 _ _ _ Shared02.fact778 Shared03.fact1193 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact154 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic32 _ _ _ Shared02.fact796 Shared03.fact1189 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact155 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact1209 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact156 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic29 _ _ _ Shared03.fact1163 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact157 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact1205 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact158 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact1167 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact159 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact1166 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact160 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact1190 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact161 : ¬(CompactSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact1174 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact162 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact1165 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact163 : ¬(PrespectralSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact1187 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact164 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic32 _ _ _ Shared02.fact769 Shared03.fact1184 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact165 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact1202 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact166 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic29 _ _ _ Shared00.fact426 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact167 : ¬(Finite (sp65)) :=
  propLogic29 _ _ _ Shared03.fact1195 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact168 : ¬(Countable (sp65)) :=
  propLogic35 _ _ _ Shared02.fact776 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact169 : ¬(FirstCountableTopology (sp65)) :=
  propLogic29 _ _ _ Shared03.fact1199 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact170 : ¬(SecondCountableTopology (sp65)) :=
  propLogic29 _ _ _ Shared03.fact1207 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact171 : ¬(BaireSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact1178 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact172 : T0Space (sp65) :=
  propLogic32 _ _ _ Shared02.fact794 Shared03.fact1212 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact173 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic31 _ _ fact101 («conditional_rule.open-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition174 : Nonempty (sp51) := by
  have h358 : Nonempty TopologyByExample.SpecRealSpace := condition50
  let : Nonempty TopologyByExample.SpecRealSpace := h358
  have h357 : Nonempty (sp51) := inferInstance
  exact h357
private theorem fact175 : ¬(T1Space (sp26)) :=
  have _h359 : Nonempty (sp51) := condition174
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact176 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h362 : Nonempty (sp51) := condition174
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact177 : ¬(T2Space (sp26)) :=
  have _h365 : Nonempty (sp51) := condition174
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact178 : TopologyByExample.DSpace (sp26) :=
  propLogic33 _ _ fact105 («conditional_rule.open-extension-d-space» (X := (sp51)))
private theorem fact179 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic33 _ _ fact106 («conditional_rule.open-extension-well-filtered» (X := (sp51)))
private theorem fact180 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic31 _ _ fact107 («conditional_rule.open-extension-sober» (X := (sp51)))
private theorem fact181 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic31 _ _ fact108 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact182 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic31 _ _ fact109 («conditional_rule.open-extension-scott» (X := (sp51)))
private theorem fact183 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic31 _ _ fact110 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact184 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic31 _ _ fact111 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact185 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic31 _ _ fact112 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact186 : CompactSpace (sp26) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp51)))
private theorem fact187 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic31 _ _ fact114 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact188 : ¬(PrespectralSpace (sp26)) :=
  propLogic31 _ _ fact115 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact189 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic33 _ _ fact116 («conditional_rule.open-extension-coherent» (X := (sp51)))
private theorem fact190 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic31 _ _ fact117 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact191 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h394 : Nonempty (sp51) := condition174
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact192 : ¬(Finite (sp26)) :=
  propLogic31 _ _ fact119 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact193 : ¬(Countable (sp26)) :=
  propLogic31 _ _ fact120 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact194 : ¬(FirstCountableTopology (sp26)) :=
  propLogic31 _ _ fact121 («conditional_rule.open-extension-first-countable» (X := (sp51)))
private theorem fact195 : ¬(SecondCountableTopology (sp26)) :=
  propLogic31 _ _ fact122 («conditional_rule.open-extension-second-countable» (X := (sp51)))
private theorem fact196 : ¬(BaireSpace (sp26)) :=
  propLogic31 _ _ fact123 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact197 : T0Space (sp26) :=
  propLogic33 _ _ fact124 («conditional_rule.open-extension-t0» (X := (sp51)))
private theorem fact198 : TopologyByExample.TDSpace (sp39) :=
  propLogic33 _ _ fact149 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition199 : Nonempty ℝ := by
  have h413 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h413
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition200 : Nonempty (ℝ × ℝ) := by
  have h414 : Nonempty ℝ := condition199
  let : Nonempty ℝ := h414
  have h415 : Nonempty ℝ := condition199
  let : Nonempty ℝ := h415
  have h412 : Nonempty (ℝ × ℝ) := inferInstance
  exact h412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition201 : Nonempty (sp65) := by
  have h416 : Nonempty (ℝ × ℝ) := condition200
  let : Nonempty (ℝ × ℝ) := h416
  have h411 : Nonempty (sp65) := inferInstance
  exact h411
private theorem fact202 : ¬(T1Space (sp39)) :=
  have _h417 : Nonempty (sp65) := condition201
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact203 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h420 : Nonempty (sp65) := condition201
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact204 : ¬(T2Space (sp39)) :=
  have _h423 : Nonempty (sp65) := condition201
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact205 : TopologyByExample.DSpace (sp39) :=
  propLogic33 _ _ fact153 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact206 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic33 _ _ fact154 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact207 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic31 _ _ fact155 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact208 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic31 _ _ fact156 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact209 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic31 _ _ fact157 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact210 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic31 _ _ fact158 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact211 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic31 _ _ fact159 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact212 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic31 _ _ fact160 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact213 : CompactSpace (sp39) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact214 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic31 _ _ fact162 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact215 : ¬(PrespectralSpace (sp39)) :=
  propLogic31 _ _ fact163 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact216 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic33 _ _ fact164 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact217 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic31 _ _ fact165 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact218 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h452 : Nonempty (sp65) := condition201
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact219 : ¬(Finite (sp39)) :=
  propLogic31 _ _ fact167 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact220 : ¬(Countable (sp39)) :=
  propLogic31 _ _ fact168 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact221 : ¬(FirstCountableTopology (sp39)) :=
  propLogic31 _ _ fact169 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact222 : ¬(SecondCountableTopology (sp39)) :=
  propLogic31 _ _ fact170 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact223 : ¬(BaireSpace (sp39)) :=
  propLogic31 _ _ fact171 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact224 : T0Space (sp39) :=
  propLogic33 _ _ fact172 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact225 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic43 _ _ _ Shared02.fact1391 («conditional_rule.sum-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact226 : ¬(T1Space (sp16)) :=
  propLogic43 _ _ _ Shared00.fact876 («conditional_rule.sum-t1» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact227 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic43 _ _ _ Shared00.fact865 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact228 : ¬(T2Space (sp16)) :=
  propLogic41 _ _ _ Shared00.fact424 («conditional_rule.sum-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact229 : TopologyByExample.DSpace (sp16) :=
  propLogic45 _ _ _ Shared03.fact1193 Shared01.fact1219 («conditional_rule.sum-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact230 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic45 _ _ _ Shared03.fact1189 Shared00.fact880 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact231 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic41 _ _ _ Shared03.fact1209 («conditional_rule.sum-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact232 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic41 _ _ _ Shared03.fact1163 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact233 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic41 _ _ _ Shared03.fact1205 («conditional_rule.sum-scott» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact234 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic41 _ _ _ Shared03.fact1167 («conditional_rule.sum-b-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact235 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic41 _ _ _ Shared03.fact1166 («conditional_rule.sum-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact236 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic41 _ _ _ Shared03.fact1190 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact237 : ¬(CompactSpace (sp16)) :=
  propLogic41 _ _ _ Shared03.fact1174 («conditional_rule.sum-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact238 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic41 _ _ _ Shared03.fact1165 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact239 : ¬(PrespectralSpace (sp16)) :=
  propLogic41 _ _ _ Shared03.fact1187 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact240 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic43 _ _ _ Shared02.fact1371 («conditional_rule.sum-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact241 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic41 _ _ _ Shared03.fact1202 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact242 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic41 _ _ _ Shared00.fact426 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact243 : ¬(Finite (sp16)) :=
  propLogic41 _ _ _ Shared03.fact1195 («conditional_rule.sum-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact244 : Countable (sp16) :=
  propLogic45 _ _ _ Shared03.fact1170 Shared02.fact1378 («conditional_rule.sum-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact245 : ¬(FirstCountableTopology (sp16)) :=
  propLogic41 _ _ _ Shared03.fact1199 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact246 : ¬(SecondCountableTopology (sp16)) :=
  propLogic41 _ _ _ Shared03.fact1207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact247 : ¬(BaireSpace (sp16)) :=
  propLogic41 _ _ _ Shared03.fact1178 («conditional_rule.sum-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact248 : T0Space (sp16) :=
  propLogic45 _ _ _ Shared03.fact1212 Shared02.fact1393 («conditional_rule.sum-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact249 : TopologyByExample.TDSpace (sp50) :=
  propLogic64 _ _ _ Shared02.fact823 Shared03.fact1204 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact250 : ¬(T1Space (sp50)) :=
  propLogic28 _ _ _ Shared03.fact1007 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact251 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic28 _ _ _ Shared03.fact993 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact252 : ¬(T2Space (sp50)) :=
  propLogic38 _ _ _ Shared00.fact424 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact253 : TopologyByExample.DSpace (sp50) :=
  propLogic64 _ _ _ Shared03.fact988 Shared03.fact1193 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact254 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic64 _ _ _ Shared03.fact1011 Shared03.fact1189 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact255 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1209 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact256 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1163 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact257 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1205 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact258 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1167 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact259 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1166 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact260 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1190 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact261 : ¬(CompactSpace (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1174 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact262 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1165 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact263 : ¬(PrespectralSpace (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1187 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact264 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic28 _ _ _ Shared03.fact979 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact265 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1202 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact266 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic38 _ _ _ Shared00.fact426 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact267 : ¬(Finite (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1195 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact268 : Countable (sp50) :=
  propLogic64 _ _ _ Shared03.fact1003 Shared03.fact1170 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact269 : ¬(FirstCountableTopology (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1199 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact270 : ¬(SecondCountableTopology (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact271 : ¬(BaireSpace (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1178 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact272 : T0Space (sp50) :=
  propLogic64 _ _ _ Shared03.fact999 Shared03.fact1212 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact273 : TopologyByExample.TDSpace (sp44) :=
  propLogic64 _ _ _ Shared03.fact1095 Shared03.fact1204 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact274 : T1Space (sp44) :=
  propLogic64 _ _ _ Shared03.fact1082 Shared03.fact1160 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact275 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic28 _ _ _ Shared03.fact1550 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact276 : ¬(T2Space (sp44)) :=
  propLogic38 _ _ _ Shared00.fact424 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact277 : TopologyByExample.DSpace (sp44) :=
  propLogic64 _ _ _ Shared03.fact1083 Shared03.fact1193 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact278 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic64 _ _ _ Shared03.fact1554 Shared03.fact1189 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact279 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact1209 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact280 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic38 _ _ _ Shared03.fact1163 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact281 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact1205 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact282 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact1167 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact283 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact1166 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact284 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact1190 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact285 : ¬(CompactSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact1174 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact286 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact1165 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact287 : ¬(PrespectralSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact1187 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact288 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic28 _ _ _ Shared03.fact1069 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact289 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact1202 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact290 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic38 _ _ _ Shared00.fact426 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact291 : ¬(Finite (sp44)) :=
  propLogic38 _ _ _ Shared03.fact1195 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact292 : Countable (sp44) :=
  propLogic64 _ _ _ Shared03.fact1080 Shared03.fact1170 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact293 : ¬(FirstCountableTopology (sp44)) :=
  propLogic38 _ _ _ Shared03.fact1199 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact294 : ¬(SecondCountableTopology (sp44)) :=
  propLogic38 _ _ _ Shared03.fact1207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact295 : ¬(BaireSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact1178 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact296 : T0Space (sp44) :=
  propLogic64 _ _ _ Shared03.fact1097 Shared03.fact1212 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact297 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic31 _ _ fact225 («conditional_rule.open-extension-t-d» (X := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition298 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h615 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition299 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h617 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h617
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition300 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h616 : Nonempty TopologyByExample.PosetTwoZeros := condition298
  let : Nonempty TopologyByExample.PosetTwoZeros := h616
  have h618 : Nonempty TopologyByExample.NatTopScottSpace := condition299
  let : Nonempty TopologyByExample.NatTopScottSpace := h618
  have h614 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h614
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition301 : Nonempty (sp16) := by
  have h619 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition300
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h619
  have h613 : Nonempty (sp16) := inferInstance
  exact h613
private theorem fact302 : ¬(T1Space (sp6)) :=
  have _h620 : Nonempty (sp16) := condition301
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp16)))
private theorem fact303 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h623 : Nonempty (sp16) := condition301
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp16)))
private theorem fact304 : ¬(T2Space (sp6)) :=
  have _h626 : Nonempty (sp16) := condition301
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp16)))
private theorem fact305 : TopologyByExample.DSpace (sp6) :=
  propLogic33 _ _ fact229 («conditional_rule.open-extension-d-space» (X := (sp16)))
private theorem fact306 : TopologyByExample.WellFilteredSpace (sp6) :=
  propLogic33 _ _ fact230 («conditional_rule.open-extension-well-filtered» (X := (sp16)))
private theorem fact307 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic31 _ _ fact231 («conditional_rule.open-extension-sober» (X := (sp16)))
private theorem fact308 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic31 _ _ fact232 («conditional_rule.open-extension-alexandrov» (X := (sp16)))
private theorem fact309 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic31 _ _ fact233 («conditional_rule.open-extension-scott» (X := (sp16)))
private theorem fact310 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic31 _ _ fact234 («conditional_rule.open-extension-b-space» (X := (sp16)))
private theorem fact311 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic31 _ _ fact235 («conditional_rule.open-extension-c-space» (X := (sp16)))
private theorem fact312 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic31 _ _ fact236 («conditional_rule.open-extension-core-compact» (X := (sp16)))
private theorem fact313 : CompactSpace (sp6) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp16)))
private theorem fact314 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic31 _ _ fact238 («conditional_rule.open-extension-locally-compact» (X := (sp16)))
private theorem fact315 : ¬(PrespectralSpace (sp6)) :=
  propLogic31 _ _ fact239 («conditional_rule.open-extension-compact-open-basis» (X := (sp16)))
private theorem fact316 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic31 _ _ fact240 («conditional_rule.open-extension-coherent» (X := (sp16)))
private theorem fact317 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic31 _ _ fact241 («conditional_rule.open-extension-noetherian» (X := (sp16)))
private theorem fact318 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h655 : Nonempty (sp16) := condition301
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact319 : ¬(Finite (sp6)) :=
  propLogic31 _ _ fact243 («conditional_rule.open-extension-finite» (X := (sp16)))
private theorem fact320 : Countable (sp6) :=
  propLogic33 _ _ fact244 («conditional_rule.open-extension-countable» (X := (sp16)))
private theorem fact321 : ¬(FirstCountableTopology (sp6)) :=
  propLogic31 _ _ fact245 («conditional_rule.open-extension-first-countable» (X := (sp16)))
private theorem fact322 : ¬(SecondCountableTopology (sp6)) :=
  propLogic31 _ _ fact246 («conditional_rule.open-extension-second-countable» (X := (sp16)))
private theorem fact323 : ¬(BaireSpace (sp6)) :=
  propLogic31 _ _ fact247 («conditional_rule.open-extension-baire» (X := (sp16)))
private theorem fact324 : T0Space (sp6) :=
  propLogic33 _ _ fact248 («conditional_rule.open-extension-t0» (X := (sp16)))
private theorem fact325 : TopologyByExample.TDSpace (sp25) :=
  propLogic33 _ _ fact249 («conditional_rule.open-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition326 : Nonempty (sp50) := by
  have h673 : Nonempty TopologyByExample.PosetTwoZeros := condition298
  let : Nonempty TopologyByExample.PosetTwoZeros := h673
  have h672 : Nonempty (sp50) := inferInstance
  exact h672
private theorem fact327 : ¬(T1Space (sp25)) :=
  have _h674 : Nonempty (sp50) := condition326
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp50)))
private theorem fact328 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h677 : Nonempty (sp50) := condition326
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp50)))
private theorem fact329 : ¬(T2Space (sp25)) :=
  have _h680 : Nonempty (sp50) := condition326
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp50)))
private theorem fact330 : TopologyByExample.DSpace (sp25) :=
  propLogic33 _ _ fact253 («conditional_rule.open-extension-d-space» (X := (sp50)))
private theorem fact331 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic33 _ _ fact254 («conditional_rule.open-extension-well-filtered» (X := (sp50)))
private theorem fact332 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic31 _ _ fact255 («conditional_rule.open-extension-sober» (X := (sp50)))
private theorem fact333 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic31 _ _ fact256 («conditional_rule.open-extension-alexandrov» (X := (sp50)))
private theorem fact334 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic31 _ _ fact257 («conditional_rule.open-extension-scott» (X := (sp50)))
private theorem fact335 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic31 _ _ fact258 («conditional_rule.open-extension-b-space» (X := (sp50)))
private theorem fact336 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic31 _ _ fact259 («conditional_rule.open-extension-c-space» (X := (sp50)))
private theorem fact337 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic31 _ _ fact260 («conditional_rule.open-extension-core-compact» (X := (sp50)))
private theorem fact338 : CompactSpace (sp25) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp50)))
private theorem fact339 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic31 _ _ fact262 («conditional_rule.open-extension-locally-compact» (X := (sp50)))
private theorem fact340 : ¬(PrespectralSpace (sp25)) :=
  propLogic31 _ _ fact263 («conditional_rule.open-extension-compact-open-basis» (X := (sp50)))
private theorem fact341 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic31 _ _ fact264 («conditional_rule.open-extension-coherent» (X := (sp50)))
private theorem fact342 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic31 _ _ fact265 («conditional_rule.open-extension-noetherian» (X := (sp50)))
private theorem fact343 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h709 : Nonempty (sp50) := condition326
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact344 : ¬(Finite (sp25)) :=
  propLogic31 _ _ fact267 («conditional_rule.open-extension-finite» (X := (sp50)))
private theorem fact345 : Countable (sp25) :=
  propLogic33 _ _ fact268 («conditional_rule.open-extension-countable» (X := (sp50)))
private theorem fact346 : ¬(FirstCountableTopology (sp25)) :=
  propLogic31 _ _ fact269 («conditional_rule.open-extension-first-countable» (X := (sp50)))
private theorem fact347 : ¬(SecondCountableTopology (sp25)) :=
  propLogic31 _ _ fact270 («conditional_rule.open-extension-second-countable» (X := (sp50)))
private theorem fact348 : ¬(BaireSpace (sp25)) :=
  propLogic31 _ _ fact271 («conditional_rule.open-extension-baire» (X := (sp50)))
private theorem fact349 : T0Space (sp25) :=
  propLogic33 _ _ fact272 («conditional_rule.open-extension-t0» (X := (sp50)))
private theorem fact350 : ¬(T1Space (sp43)) :=
  propLogic28 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact351 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact352 : ¬(T2Space (sp43)) :=
  propLogic38 _ _ _ Shared00.fact424 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact353 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic38 _ _ _ Shared00.fact426 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact354 : TopologyByExample.TDSpace (sp41) :=
  propLogic32 _ _ _ Shared02.fact1106 Shared02.fact620 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact355 : ¬(T1Space (sp41)) :=
  propLogic29 _ _ _ Shared02.fact599 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact356 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic29 _ _ _ Shared02.fact601 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact357 : ¬(T2Space (sp41)) :=
  propLogic29 _ _ _ Shared02.fact622 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact358 : TopologyByExample.DSpace (sp41) :=
  propLogic32 _ _ _ Shared02.fact1098 Shared02.fact590 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact359 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic32 _ _ _ Shared02.fact1116 Shared02.fact623 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact360 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic29 _ _ _ Shared02.fact619 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact361 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic29 _ _ _ Shared02.fact556 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact362 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic29 _ _ _ Shared02.fact616 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact363 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic29 _ _ _ Shared02.fact560 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact364 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic29 _ _ _ Shared02.fact572 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact365 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic29 _ _ _ Shared02.fact587 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact366 : ¬(CompactSpace (sp41)) :=
  propLogic35 _ _ _ Shared00.fact544 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact367 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic29 _ _ _ Shared02.fact602 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact368 : ¬(PrespectralSpace (sp41)) :=
  propLogic29 _ _ _ Shared02.fact579 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact369 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic32 _ _ _ Shared00.fact943 Shared02.fact576 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact370 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic29 _ _ _ Shared02.fact609 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact371 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic29 _ _ _ Shared02.fact624 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact372 : ¬(Finite (sp41)) :=
  propLogic29 _ _ _ Shared02.fact592 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact373 : Countable (sp41) :=
  propLogic32 _ _ _ Shared03.fact512 Shared02.fact588 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact374 : ¬(FirstCountableTopology (sp41)) :=
  propLogic29 _ _ _ Shared02.fact596 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact375 : ¬(SecondCountableTopology (sp41)) :=
  propLogic29 _ _ _ Shared02.fact618 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact376 : ¬(BaireSpace (sp41)) :=
  propLogic29 _ _ _ Shared02.fact571 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact377 : T0Space (sp41) :=
  propLogic32 _ _ _ Shared02.fact1109 Shared02.fact621 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact378 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic29 _ _ _ Shared00.fact933 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact379 : ¬(T1Space (sp35)) :=
  propLogic29 _ _ _ Shared00.fact936 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact380 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic29 _ _ _ Shared00.fact929 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact381 : ¬(T2Space (sp35)) :=
  propLogic29 _ _ _ Shared00.fact937 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact382 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic29 _ _ _ Shared00.fact927 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact383 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic29 _ _ _ Shared00.fact938 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact384 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic29 _ _ _ Shared00.fact931 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact385 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace
private theorem fact386 : PreconnectedSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact387 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
private theorem fact388 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HalfDisc) :=
  propLogic5 _ _ fact387 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact389 : ¬(TopologyByExample.PSpace TopologyByExample.HalfDisc) :=
  propLogic39 _ _ _ fact386 fact388 (fun _ _ ↦ «conditional_rule.p-space-connected-strongly-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact390 : ¬(AlexandrovDiscrete TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact389 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact391 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic35 _ _ _ fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact392 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
private theorem fact393 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact392 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
private theorem fact394 : T25Space TopologyByExample.HalfDisc :=
  propLogic6 _ _ fact393 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
private theorem fact395 : T2Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact394 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact396 : T1Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact395 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact397 : TopologyByExample.TDSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact396 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact398 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc) :=
  propLogic14 _ _ _ fact397 fact390 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact399 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic35 _ _ _ fact398 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact400 : TopologyByExample.KCSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact395 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.HalfDisc)))
private theorem fact401 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace
private theorem fact402 : ¬(RegularSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact401 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HalfDisc)))
private theorem fact403 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact402 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact404 : ¬(ZeroDimensionalSpace TopologyByExample.HalfDisc) :=
  propLogic5 _ _ fact403 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact405 : ¬(PrespectralSpace TopologyByExample.HalfDisc) :=
  propLogic7 _ _ _ fact400 fact404 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact406 : ¬(TopologyByExample.BSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact405 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact407 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic35 _ _ _ fact406 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact408 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic37 _ _ _ fact395 fact402 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact409 : ¬(LocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact408 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact410 : ¬(TopologyByExample.CSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact409 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact411 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic35 _ _ _ fact410 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact412 : TopologyByExample.SoberSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact395 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact413 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc) :=
  propLogic4 _ _ _ fact412 fact409 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact414 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic35 _ _ _ fact413 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact415 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact387 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact416 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact415 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact417 : ¬(CompactSpace (sp35)) :=
  propLogic35 _ _ _ fact416 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact418 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic35 _ _ _ fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact419 : ¬(PrespectralSpace (sp35)) :=
  propLogic35 _ _ _ fact405 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact420 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic29 _ _ _ Shared00.fact922 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact421 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc) :=
  propLogic5 _ _ fact416 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact422 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic35 _ _ _ fact421 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact423 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic35 _ _ _ fact404 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact424 : ¬(Finite TopologyByExample.HalfDisc) :=
  propLogic5 _ _ fact416 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact425 : ¬(Finite (sp35)) :=
  propLogic35 _ _ _ fact424 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact426 : Cardinal.mk TopologyByExample.HalfDisc = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.halfDisc
private theorem fact427 : ¬(Cardinal.mk TopologyByExample.HalfDisc < Cardinal.continuum) :=
  propLogic88 _ _ fact426 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact428 : ¬(Countable TopologyByExample.HalfDisc) :=
  propLogic5 _ _ fact427 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)))
private theorem fact429 : ¬(Countable (sp35)) :=
  propLogic35 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact430 : FirstCountableTopology TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.firstCountableTopology
private theorem fact431 : FirstCountableTopology (sp35) :=
  propLogic32 _ _ _ fact430 Shared00.fact928 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact432 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
private theorem fact433 : ¬(∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic88 _ _ fact432 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact434 : ¬(LindelofSpace TopologyByExample.HalfDisc) :=
  propLogic5 _ _ fact433 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.HalfDisc)))
private theorem fact435 : ¬(SecondCountableTopology TopologyByExample.HalfDisc) :=
  propLogic5 _ _ fact434 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HalfDisc)))
private theorem fact436 : ¬(SecondCountableTopology (sp35)) :=
  propLogic35 _ _ _ fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact437 : ¬(BaireSpace (sp35)) :=
  propLogic29 _ _ _ Shared00.fact921 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact438 : T0Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact396 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact439 : T0Space (sp35) :=
  propLogic32 _ _ _ fact438 Shared00.fact934 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact440 : TopologyByExample.TDSpace (sp49) :=
  propLogic32 _ _ _ fact397 Shared02.fact1047 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact441 : ¬(T1Space (sp49)) :=
  propLogic29 _ _ _ Shared02.fact1050 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact442 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic29 _ _ _ Shared02.fact1036 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact443 : ¬(T2Space (sp49)) :=
  propLogic29 _ _ _ Shared02.fact1052 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact444 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic29 _ _ _ Shared02.fact1029 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact445 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic29 _ _ _ Shared02.fact1053 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact446 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic29 _ _ _ Shared02.fact1046 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact447 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic35 _ _ _ fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact448 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic35 _ _ _ fact398 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact449 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic35 _ _ _ fact406 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact450 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic35 _ _ _ fact410 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact451 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic35 _ _ _ fact413 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact452 : ¬(CompactSpace (sp49)) :=
  propLogic35 _ _ _ fact416 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact453 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic35 _ _ _ fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact454 : ¬(PrespectralSpace (sp49)) :=
  propLogic35 _ _ _ fact405 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact455 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic29 _ _ _ Shared02.fact1017 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact456 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic35 _ _ _ fact421 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact457 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic35 _ _ _ fact404 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact458 : ¬(Finite (sp49)) :=
  propLogic35 _ _ _ fact424 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact459 : ¬(Countable (sp49)) :=
  propLogic35 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact460 : FirstCountableTopology (sp49) :=
  propLogic32 _ _ _ fact430 Shared02.fact1034 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact461 : ¬(SecondCountableTopology (sp49)) :=
  propLogic35 _ _ _ fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact462 : ¬(BaireSpace (sp49)) :=
  propLogic29 _ _ _ Shared02.fact1011 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact463 : T0Space (sp49) :=
  propLogic32 _ _ _ fact438 Shared02.fact1049 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact464 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic29 _ _ _ Shared02.fact700 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact465 : ¬(T1Space (sp17)) :=
  propLogic29 _ _ _ Shared02.fact887 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact466 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic29 _ _ _ Shared02.fact884 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact467 : ¬(T2Space (sp17)) :=
  propLogic29 _ _ _ Shared02.fact888 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact468 : TopologyByExample.DSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact396 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact469 : TopologyByExample.DSpace (sp64) :=
  propLogic77 _ _ _ fact468 Shared02.fact41 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact470 : TopologyByExample.DSpace (sp17) :=
  propLogic32 _ _ _ fact469 Shared02.fact680 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact471 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic29 _ _ _ Shared02.fact706 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact472 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic29 _ _ _ Shared02.fact697 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact473 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic29 _ _ _ Shared02.fact875 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact474 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic29 _ _ _ Shared02.fact886 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact475 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic29 _ _ _ Shared02.fact876 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact476 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic29 _ _ _ Shared02.fact878 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition477 : Nonempty TopologyByExample.HalfDisc := by
  have h965 : Nonempty TopologyByExample.HalfDisc := inferInstance
  exact h965
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition478 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h967 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h967
private theorem fact479 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  have _h966 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h968 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic35 _ _ _ fact413 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact480 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic35 _ _ _ fact479 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact481 : ¬(CompactSpace (sp64)) :=
  have _h973 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h974 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic35 _ _ _ fact416 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact482 : ¬(CompactSpace (sp17)) :=
  propLogic35 _ _ _ fact481 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact483 : ¬(LocallyCompactSpace (sp64)) :=
  have _h979 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h980 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic111 _ _ _ fact409 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact484 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic35 _ _ _ fact483 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact485 : ¬(PrespectralSpace (sp64)) :=
  have _h985 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h986 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic35 _ _ _ fact405 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact486 : ¬(PrespectralSpace (sp17)) :=
  propLogic35 _ _ _ fact485 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact487 : ¬(TopologyByExample.CoherentSpace (sp64)) :=
  have _h991 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h992 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic75 _ _ _ _ _ Shared03.fact666 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact488 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic35 _ _ _ fact487 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact489 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  have _h997 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h998 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic29 _ _ _ Shared03.fact688 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact490 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic35 _ _ _ fact489 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact491 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic29 _ _ _ Shared02.fact889 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact492 : ¬(Finite (sp17)) :=
  propLogic29 _ _ _ Shared02.fact883 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact493 : ¬(Countable (sp64)) :=
  have _h1007 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h1008 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic29 _ _ _ Shared03.fact676 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact494 : ¬(Countable (sp17)) :=
  propLogic35 _ _ _ fact493 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact495 : FirstCountableTopology (sp64) :=
  propLogic77 _ _ _ fact430 Shared03.fact682 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact496 : FirstCountableTopology (sp17) :=
  propLogic32 _ _ _ fact495 Shared02.fact685 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact497 : ¬(SecondCountableTopology (sp64)) :=
  have _h1017 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic19 _ _ fact435 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact498 : ¬(SecondCountableTopology (sp17)) :=
  propLogic35 _ _ _ fact497 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact499 : ¬(BaireSpace (sp17)) :=
  propLogic29 _ _ _ Shared02.fact877 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact500 : T0Space (sp64) :=
  propLogic77 _ _ _ fact438 Shared03.fact699 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact501 : T0Space (sp17) :=
  propLogic32 _ _ _ fact500 Shared02.fact703 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact502 : TopologyByExample.TDSpace (sp40) :=
  propLogic45 _ _ _ fact397 Shared00.fact769 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact503 : ¬(T1Space (sp40)) :=
  propLogic43 _ _ _ Shared00.fact771 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact504 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic43 _ _ _ Shared00.fact762 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact505 : ¬(T2Space (sp40)) :=
  propLogic43 _ _ _ Shared00.fact773 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact506 : TopologyByExample.DSpace (sp40) :=
  propLogic45 _ _ _ fact468 Shared00.fact755 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact507 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic43 _ _ _ Shared00.fact774 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact508 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic43 _ _ _ Shared00.fact768 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact509 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic41 _ _ _ fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact510 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic41 _ _ _ fact398 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact511 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic41 _ _ _ fact406 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact512 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic41 _ _ _ fact410 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact513 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic41 _ _ _ fact413 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact514 : ¬(CompactSpace (sp40)) :=
  propLogic41 _ _ _ fact416 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact515 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic41 _ _ _ fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact516 : ¬(PrespectralSpace (sp40)) :=
  propLogic41 _ _ _ fact405 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact517 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic43 _ _ _ Shared00.fact751 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact518 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic41 _ _ _ fact421 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact519 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic41 _ _ _ fact404 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact520 : ¬(Finite (sp40)) :=
  propLogic41 _ _ _ fact424 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact521 : ¬(Countable (sp40)) :=
  propLogic41 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact522 : FirstCountableTopology (sp40) :=
  propLogic45 _ _ _ fact430 Shared00.fact760 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact523 : ¬(SecondCountableTopology (sp40)) :=
  propLogic41 _ _ _ fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact524 : ¬(BaireSpace (sp40)) :=
  propLogic43 _ _ _ Shared00.fact749 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact525 : T0Space (sp40) :=
  propLogic45 _ _ _ fact438 Shared00.fact770 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact526 : TopologyByExample.TDSpace (sp52) :=
  propLogic45 _ _ _ fact397 Shared02.fact654 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact527 : T1Space (sp52) :=
  propLogic45 _ _ _ fact396 Shared00.fact735 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact528 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic43 _ _ _ Shared00.fact721 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact529 : ¬(T2Space (sp52)) :=
  propLogic43 _ _ _ Shared00.fact737 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact530 : TopologyByExample.DSpace (sp52) :=
  propLogic45 _ _ _ fact468 Shared02.fact638 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact531 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic43 _ _ _ Shared02.fact660 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact532 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic43 _ _ _ Shared02.fact652 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact533 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic41 _ _ _ fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact534 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic41 _ _ _ fact398 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact535 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic41 _ _ _ fact406 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact536 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic41 _ _ _ fact410 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact537 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic41 _ _ _ fact413 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact538 : ¬(CompactSpace (sp52)) :=
  propLogic41 _ _ _ fact416 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact539 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic41 _ _ _ fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact540 : ¬(PrespectralSpace (sp52)) :=
  propLogic41 _ _ _ fact405 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact541 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic43 _ _ _ Shared02.fact634 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact542 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic41 _ _ _ fact421 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact543 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic41 _ _ _ fact404 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact544 : ¬(Finite (sp52)) :=
  propLogic41 _ _ _ fact424 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact545 : ¬(Countable (sp52)) :=
  propLogic41 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact546 : FirstCountableTopology (sp52) :=
  propLogic45 _ _ _ fact430 Shared02.fact642 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact547 : ¬(SecondCountableTopology (sp52)) :=
  propLogic41 _ _ _ fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact548 : ¬(BaireSpace (sp52)) :=
  propLogic43 _ _ _ Shared02.fact630 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact549 : T0Space (sp52) :=
  propLogic45 _ _ _ fact438 Shared02.fact656 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact550 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic31 _ _ fact378 («conditional_rule.open-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition551 : Nonempty (sp35) := by
  have h1126 : Nonempty TopologyByExample.HalfDisc := condition477
  let : Nonempty TopologyByExample.HalfDisc := h1126
  have h1125 : Nonempty (sp35) := inferInstance
  exact h1125
private theorem fact552 : ¬(T1Space (sp14)) :=
  have _h1127 : Nonempty (sp35) := condition551
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp35)))
private theorem fact553 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h1130 : Nonempty (sp35) := condition551
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp35)))
private theorem fact554 : ¬(T2Space (sp14)) :=
  have _h1133 : Nonempty (sp35) := condition551
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp35)))
private theorem fact555 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic31 _ _ fact382 («conditional_rule.open-extension-d-space» (X := (sp35)))
private theorem fact556 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic31 _ _ fact383 («conditional_rule.open-extension-well-filtered» (X := (sp35)))
private theorem fact557 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic31 _ _ fact384 («conditional_rule.open-extension-sober» (X := (sp35)))
private theorem fact558 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic31 _ _ fact391 («conditional_rule.open-extension-alexandrov» (X := (sp35)))
private theorem fact559 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic31 _ _ fact399 («conditional_rule.open-extension-scott» (X := (sp35)))
private theorem fact560 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic31 _ _ fact407 («conditional_rule.open-extension-b-space» (X := (sp35)))
private theorem fact561 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic31 _ _ fact411 («conditional_rule.open-extension-c-space» (X := (sp35)))
private theorem fact562 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic31 _ _ fact414 («conditional_rule.open-extension-core-compact» (X := (sp35)))
private theorem fact563 : CompactSpace (sp14) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp35)))
private theorem fact564 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic31 _ _ fact418 («conditional_rule.open-extension-locally-compact» (X := (sp35)))
private theorem fact565 : ¬(PrespectralSpace (sp14)) :=
  propLogic31 _ _ fact419 («conditional_rule.open-extension-compact-open-basis» (X := (sp35)))
private theorem fact566 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic31 _ _ fact420 («conditional_rule.open-extension-coherent» (X := (sp35)))
private theorem fact567 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic31 _ _ fact422 («conditional_rule.open-extension-noetherian» (X := (sp35)))
private theorem fact568 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h1162 : Nonempty (sp35) := condition551
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact569 : ¬(Finite (sp14)) :=
  propLogic31 _ _ fact425 («conditional_rule.open-extension-finite» (X := (sp35)))
private theorem fact570 : ¬(Countable (sp14)) :=
  propLogic31 _ _ fact429 («conditional_rule.open-extension-countable» (X := (sp35)))
private theorem fact571 : FirstCountableTopology (sp14) :=
  propLogic33 _ _ fact431 («conditional_rule.open-extension-first-countable» (X := (sp35)))
private theorem fact572 : ¬(SecondCountableTopology (sp14)) :=
  propLogic31 _ _ fact436 («conditional_rule.open-extension-second-countable» (X := (sp35)))
private theorem fact573 : ¬(BaireSpace (sp14)) :=
  propLogic31 _ _ fact437 («conditional_rule.open-extension-baire» (X := (sp35)))
private theorem fact574 : T0Space (sp14) :=
  propLogic33 _ _ fact439 («conditional_rule.open-extension-t0» (X := (sp35)))
private theorem fact575 : TopologyByExample.TDSpace (sp24) :=
  propLogic33 _ _ fact440 («conditional_rule.open-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition576 : Nonempty (sp49) := by
  have h1180 : Nonempty TopologyByExample.HalfDisc := condition477
  let : Nonempty TopologyByExample.HalfDisc := h1180
  have h1179 : Nonempty (sp49) := inferInstance
  exact h1179
private theorem fact577 : ¬(T1Space (sp24)) :=
  have _h1181 : Nonempty (sp49) := condition576
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact578 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h1184 : Nonempty (sp49) := condition576
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact579 : ¬(T2Space (sp24)) :=
  have _h1187 : Nonempty (sp49) := condition576
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact580 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic31 _ _ fact444 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact581 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic31 _ _ fact445 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact582 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic31 _ _ fact446 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact583 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic31 _ _ fact447 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact584 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic31 _ _ fact448 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact585 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic31 _ _ fact449 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact586 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic31 _ _ fact450 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact587 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic31 _ _ fact451 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact588 : CompactSpace (sp24) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact589 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic31 _ _ fact453 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact590 : ¬(PrespectralSpace (sp24)) :=
  propLogic31 _ _ fact454 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact591 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic31 _ _ fact455 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact592 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic31 _ _ fact456 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact593 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h1216 : Nonempty (sp49) := condition576
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact594 : ¬(Finite (sp24)) :=
  propLogic31 _ _ fact458 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact595 : ¬(Countable (sp24)) :=
  propLogic31 _ _ fact459 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact596 : FirstCountableTopology (sp24) :=
  propLogic33 _ _ fact460 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact597 : ¬(SecondCountableTopology (sp24)) :=
  propLogic31 _ _ fact461 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact598 : ¬(BaireSpace (sp24)) :=
  propLogic31 _ _ fact462 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact599 : T0Space (sp24) :=
  propLogic33 _ _ fact463 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact600 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic31 _ _ fact464 («conditional_rule.open-extension-t-d» (X := (sp17)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition601 : Nonempty (sp64) := by
  have h1235 : Nonempty TopologyByExample.HalfDisc := condition477
  let : Nonempty TopologyByExample.HalfDisc := h1235
  have h1236 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1236
  have h1234 : Nonempty (sp64) := inferInstance
  exact h1234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition602 : Nonempty (sp17) := by
  have h1237 : Nonempty (sp64) := condition601
  let : Nonempty (sp64) := h1237
  have h1233 : Nonempty (sp17) := inferInstance
  exact h1233
private theorem fact603 : ¬(T1Space (sp7)) :=
  have _h1238 : Nonempty (sp17) := condition602
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp17)))
private theorem fact604 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h1241 : Nonempty (sp17) := condition602
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp17)))
private theorem fact605 : ¬(T2Space (sp7)) :=
  have _h1244 : Nonempty (sp17) := condition602
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp17)))
private theorem fact606 : TopologyByExample.DSpace (sp7) :=
  propLogic33 _ _ fact470 («conditional_rule.open-extension-d-space» (X := (sp17)))
private theorem fact607 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic31 _ _ fact471 («conditional_rule.open-extension-well-filtered» (X := (sp17)))
private theorem fact608 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic31 _ _ fact472 («conditional_rule.open-extension-sober» (X := (sp17)))
private theorem fact609 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic31 _ _ fact473 («conditional_rule.open-extension-alexandrov» (X := (sp17)))
private theorem fact610 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic31 _ _ fact474 («conditional_rule.open-extension-scott» (X := (sp17)))
private theorem fact611 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic31 _ _ fact475 («conditional_rule.open-extension-b-space» (X := (sp17)))
private theorem fact612 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic31 _ _ fact476 («conditional_rule.open-extension-c-space» (X := (sp17)))
private theorem fact613 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic31 _ _ fact480 («conditional_rule.open-extension-core-compact» (X := (sp17)))
private theorem fact614 : CompactSpace (sp7) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp17)))
private theorem fact615 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic31 _ _ fact484 («conditional_rule.open-extension-locally-compact» (X := (sp17)))
private theorem fact616 : ¬(PrespectralSpace (sp7)) :=
  propLogic31 _ _ fact486 («conditional_rule.open-extension-compact-open-basis» (X := (sp17)))
private theorem fact617 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic31 _ _ fact488 («conditional_rule.open-extension-coherent» (X := (sp17)))
private theorem fact618 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic31 _ _ fact490 («conditional_rule.open-extension-noetherian» (X := (sp17)))
private theorem fact619 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h1273 : Nonempty (sp17) := condition602
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact620 : ¬(Finite (sp7)) :=
  propLogic31 _ _ fact492 («conditional_rule.open-extension-finite» (X := (sp17)))
private theorem fact621 : ¬(Countable (sp7)) :=
  propLogic31 _ _ fact494 («conditional_rule.open-extension-countable» (X := (sp17)))
private theorem fact622 : FirstCountableTopology (sp7) :=
  propLogic33 _ _ fact496 («conditional_rule.open-extension-first-countable» (X := (sp17)))
private theorem fact623 : ¬(SecondCountableTopology (sp7)) :=
  propLogic31 _ _ fact498 («conditional_rule.open-extension-second-countable» (X := (sp17)))
private theorem fact624 : ¬(BaireSpace (sp7)) :=
  propLogic31 _ _ fact499 («conditional_rule.open-extension-baire» (X := (sp17)))
private theorem fact625 : T0Space (sp7) :=
  propLogic33 _ _ fact501 («conditional_rule.open-extension-t0» (X := (sp17)))
private theorem fact626 : TopologyByExample.TDSpace (sp28) :=
  propLogic33 _ _ fact526 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition627 : Nonempty (sp52) := by
  have h1291 : Nonempty TopologyByExample.HalfDisc := condition477
  let : Nonempty TopologyByExample.HalfDisc := h1291
  have h1290 : Nonempty (sp52) := inferInstance
  exact h1290
private theorem fact628 : ¬(T1Space (sp28)) :=
  have _h1292 : Nonempty (sp52) := condition627
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact629 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h1295 : Nonempty (sp52) := condition627
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact630 : ¬(T2Space (sp28)) :=
  have _h1298 : Nonempty (sp52) := condition627
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact631 : TopologyByExample.DSpace (sp28) :=
  propLogic33 _ _ fact530 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact632 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic31 _ _ fact531 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact633 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic31 _ _ fact532 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact634 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic31 _ _ fact533 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact635 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic31 _ _ fact534 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact636 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic31 _ _ fact535 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact637 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic31 _ _ fact536 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact638 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic31 _ _ fact537 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact639 : CompactSpace (sp28) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact640 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic31 _ _ fact539 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact641 : ¬(PrespectralSpace (sp28)) :=
  propLogic31 _ _ fact540 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact642 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic31 _ _ fact541 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact643 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic31 _ _ fact542 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact644 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h1327 : Nonempty (sp52) := condition627
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact645 : ¬(Finite (sp28)) :=
  propLogic31 _ _ fact544 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact646 : ¬(Countable (sp28)) :=
  propLogic31 _ _ fact545 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact647 : FirstCountableTopology (sp28) :=
  propLogic33 _ _ fact546 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact648 : ¬(SecondCountableTopology (sp28)) :=
  propLogic31 _ _ fact547 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact649 : ¬(BaireSpace (sp28)) :=
  propLogic31 _ _ fact548 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact650 : T0Space (sp28) :=
  propLogic33 _ _ fact549 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact651 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic29 _ _ _ Shared02.fact700 («conditional_rule.sum-t-d» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact652 : ¬(T1Space (sp15)) :=
  propLogic29 _ _ _ Shared02.fact887 («conditional_rule.sum-t1» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact653 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic29 _ _ _ Shared02.fact884 («conditional_rule.sum-kc-space» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact654 : ¬(T2Space (sp15)) :=
  propLogic29 _ _ _ Shared02.fact888 («conditional_rule.sum-t2» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact655 : TopologyByExample.DSpace (sp62) :=
  propLogic77 _ _ _ Shared02.fact378 Shared02.fact41 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact656 : TopologyByExample.DSpace (sp15) :=
  propLogic32 _ _ _ fact655 Shared02.fact680 («conditional_rule.sum-d-space» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact657 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic29 _ _ _ Shared02.fact706 («conditional_rule.sum-well-filtered» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact658 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic29 _ _ _ Shared02.fact697 («conditional_rule.sum-sober» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact659 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic29 _ _ _ Shared02.fact875 («conditional_rule.sum-alexandrov» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact660 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic29 _ _ _ Shared02.fact886 («conditional_rule.sum-scott» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact661 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic29 _ _ _ Shared02.fact876 («conditional_rule.sum-b-space» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact662 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic29 _ _ _ Shared02.fact878 («conditional_rule.sum-c-space» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact663 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic77 _ _ _ Shared02.fact377 Shared03.fact674 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact664 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic32 _ _ _ fact663 Shared02.fact881 («conditional_rule.sum-core-compact» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact665 : CompactSpace (sp62) :=
  propLogic77 _ _ _ Shared02.fact362 Shared03.fact668 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact666 : CompactSpace (sp15) :=
  propLogic32 _ _ _ fact665 Shared02.fact879 («conditional_rule.sum-compact» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact667 : LocallyCompactSpace (sp62) :=
  propLogic77 _ _ _ Shared02.fact376 Shared03.fact673 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact668 : LocallyCompactSpace (sp15) :=
  propLogic32 _ _ _ fact667 Shared02.fact885 («conditional_rule.sum-locally-compact» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition669 : Nonempty TopologyByExample.Helly.Space := by
  have h1379 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h1379
private theorem fact670 : ¬(PrespectralSpace (sp62)) :=
  have _h1380 : Nonempty TopologyByExample.Helly.Space := condition669
  have _h1381 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic35 _ _ _ Shared02.fact375 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact671 : ¬(PrespectralSpace (sp15)) :=
  propLogic35 _ _ _ fact670 («conditional_rule.sum-compact-open-basis» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact672 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  have _h1386 : Nonempty TopologyByExample.Helly.Space := condition669
  have _h1387 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic75 _ _ _ _ _ Shared03.fact666 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact673 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic35 _ _ _ fact672 («conditional_rule.sum-coherent» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact674 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h1392 : Nonempty TopologyByExample.Helly.Space := condition669
  have _h1393 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic29 _ _ _ Shared03.fact688 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact675 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic35 _ _ _ fact674 («conditional_rule.sum-noetherian» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact676 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic29 _ _ _ Shared02.fact889 («conditional_rule.sum-zero-dimensional» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact677 : ¬(Finite (sp15)) :=
  propLogic29 _ _ _ Shared02.fact883 («conditional_rule.sum-finite» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact678 : ¬(Countable (sp62)) :=
  have _h1402 : Nonempty TopologyByExample.Helly.Space := condition669
  have _h1403 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic29 _ _ _ Shared03.fact676 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact679 : ¬(Countable (sp15)) :=
  propLogic35 _ _ _ fact678 («conditional_rule.sum-countable» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact680 : FirstCountableTopology (sp62) :=
  propLogic77 _ _ _ Shared02.fact381 Shared03.fact682 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact681 : FirstCountableTopology (sp15) :=
  propLogic32 _ _ _ fact680 Shared02.fact685 («conditional_rule.sum-first-countable» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact682 : ¬(SecondCountableTopology (sp62)) :=
  have _h1412 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic19 _ _ Shared02.fact379 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact683 : ¬(SecondCountableTopology (sp15)) :=
  propLogic35 _ _ _ fact682 («conditional_rule.sum-second-countable» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact684 : ¬(BaireSpace (sp15)) :=
  propLogic29 _ _ _ Shared02.fact877 («conditional_rule.sum-baire» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact685 : T0Space (sp62) :=
  propLogic77 _ _ _ Shared02.fact385 Shared03.fact699 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact686 : T0Space (sp15) :=
  propLogic32 _ _ _ fact685 Shared02.fact703 («conditional_rule.sum-t0» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact687 : TopologyByExample.TDSpace (sp47) :=
  propLogic45 _ _ _ Shared02.fact359 Shared02.fact654 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact688 : T1Space (sp47) :=
  propLogic45 _ _ _ Shared02.fact352 Shared00.fact735 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact689 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic43 _ _ _ Shared00.fact721 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact690 : ¬(T2Space (sp47)) :=
  propLogic43 _ _ _ Shared00.fact737 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact691 : TopologyByExample.DSpace (sp47) :=
  propLogic45 _ _ _ Shared02.fact378 Shared02.fact638 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact692 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic43 _ _ _ Shared02.fact660 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact693 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic43 _ _ _ Shared02.fact652 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact694 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic41 _ _ _ Shared02.fact358 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact695 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic41 _ _ _ Shared02.fact384 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact696 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic41 _ _ _ Shared02.fact361 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact697 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic41 _ _ _ Shared02.fact360 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact698 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic45 _ _ _ Shared02.fact377 Shared00.fact708 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact699 : CompactSpace (sp47) :=
  propLogic45 _ _ _ Shared02.fact362 Shared00.fact702 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact700 : LocallyCompactSpace (sp47) :=
  propLogic45 _ _ _ Shared02.fact376 Shared00.fact722 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact701 : ¬(PrespectralSpace (sp47)) :=
  propLogic41 _ _ _ Shared02.fact375 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact702 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic43 _ _ _ Shared02.fact634 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact703 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic41 _ _ _ Shared02.fact383 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact704 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic41 _ _ _ Shared02.fact374 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact705 : ¬(Finite (sp47)) :=
  propLogic41 _ _ _ Shared02.fact380 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact706 : ¬(Countable (sp47)) :=
  propLogic41 _ _ _ Shared02.fact356 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact707 : FirstCountableTopology (sp47) :=
  propLogic45 _ _ _ Shared02.fact381 Shared02.fact642 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact708 : ¬(SecondCountableTopology (sp47)) :=
  propLogic41 _ _ _ Shared02.fact379 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact709 : ¬(BaireSpace (sp47)) :=
  propLogic43 _ _ _ Shared02.fact630 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact710 : T0Space (sp47) :=
  propLogic45 _ _ _ Shared02.fact385 Shared02.fact656 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact711 : ¬(TopologyByExample.TDSpace (sp67)) :=
  propLogic38 _ _ _ Shared02.fact1270 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact712 : ¬(T1Space (sp67)) :=
  propLogic38 _ _ _ Shared00.fact935 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact713 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic38 _ _ _ Shared00.fact967 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact714 : ¬(T2Space (sp67)) :=
  propLogic38 _ _ _ Shared00.fact969 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact715 : ¬(TopologyByExample.DSpace (sp67)) :=
  propLogic38 _ _ _ Shared03.fact570 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact716 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic38 _ _ _ Shared03.fact589 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact717 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic38 _ _ _ Shared03.fact590 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact718 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic28 _ _ _ fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact719 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic28 _ _ _ fact398 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact720 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic28 _ _ _ fact406 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact721 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic28 _ _ _ fact410 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact722 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic28 _ _ _ fact413 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact723 : ¬(CompactSpace (sp67)) :=
  propLogic28 _ _ _ fact416 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact724 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic28 _ _ _ fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact725 : ¬(PrespectralSpace (sp67)) :=
  propLogic28 _ _ _ fact405 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact726 : TopologyByExample.CoherentSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact400 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact727 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic64 _ _ _ fact726 Shared03.fact563 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact728 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic28 _ _ _ fact421 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact729 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic28 _ _ _ fact404 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact730 : ¬(Finite (sp67)) :=
  propLogic28 _ _ _ fact424 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact731 : ¬(Countable (sp67)) :=
  propLogic28 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact732 : FirstCountableTopology (sp67) :=
  propLogic64 _ _ _ fact430 Shared03.fact575 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact733 : ¬(SecondCountableTopology (sp67)) :=
  propLogic28 _ _ _ fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact734 : ¬(BaireSpace (sp67)) :=
  propLogic38 _ _ _ Shared02.fact1235 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact735 : T0Space (sp67) :=
  propLogic64 _ _ _ fact438 Shared03.fact588 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact736 : TopologyByExample.TDSpace (sp68) :=
  propLogic64 _ _ _ fact397 Shared03.fact644 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact737 : ¬(T1Space (sp68)) :=
  propLogic38 _ _ _ Shared03.fact646 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact738 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic38 _ _ _ Shared02.fact1035 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact739 : ¬(T2Space (sp68)) :=
  propLogic38 _ _ _ Shared02.fact1051 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact740 : ¬(TopologyByExample.DSpace (sp68)) :=
  propLogic38 _ _ _ Shared03.fact153 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact741 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic38 _ _ _ Shared03.fact694 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact742 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic38 _ _ _ Shared03.fact695 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact743 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic28 _ _ _ fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact744 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic28 _ _ _ fact398 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact745 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic28 _ _ _ fact406 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact746 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic28 _ _ _ fact410 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact747 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic28 _ _ _ fact413 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact748 : ¬(CompactSpace (sp68)) :=
  propLogic28 _ _ _ fact416 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact749 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic28 _ _ _ fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact750 : ¬(PrespectralSpace (sp68)) :=
  propLogic28 _ _ _ fact405 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact751 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic64 _ _ _ fact726 Shared01.fact1240 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact752 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic28 _ _ _ fact421 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact753 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic28 _ _ _ fact404 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact754 : ¬(Finite (sp68)) :=
  propLogic28 _ _ _ fact424 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact755 : ¬(Countable (sp68)) :=
  propLogic28 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact756 : FirstCountableTopology (sp68) :=
  propLogic64 _ _ _ fact430 Shared03.fact683 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact757 : ¬(SecondCountableTopology (sp68)) :=
  propLogic28 _ _ _ fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact758 : ¬(BaireSpace (sp68)) :=
  propLogic38 _ _ _ Shared03.fact663 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact759 : T0Space (sp68) :=
  propLogic64 _ _ _ fact438 Shared03.fact203 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact760 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic43 _ _ _ Shared02.fact700 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact761 : ¬(T1Space (sp54)) :=
  propLogic43 _ _ _ Shared02.fact887 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact762 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic43 _ _ _ Shared02.fact884 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact763 : ¬(T2Space (sp54)) :=
  propLogic43 _ _ _ Shared02.fact888 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact764 : TopologyByExample.DSpace (sp54) :=
  propLogic45 _ _ _ fact468 Shared02.fact680 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact765 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic43 _ _ _ Shared02.fact706 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact766 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic43 _ _ _ Shared02.fact697 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact767 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic41 _ _ _ fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact768 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic41 _ _ _ fact398 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact769 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic41 _ _ _ fact406 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact770 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic41 _ _ _ fact410 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact771 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic41 _ _ _ fact413 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact772 : ¬(CompactSpace (sp54)) :=
  propLogic41 _ _ _ fact416 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact773 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic41 _ _ _ fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact774 : ¬(PrespectralSpace (sp54)) :=
  propLogic41 _ _ _ fact405 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact775 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic45 _ _ _ fact726 Shared02.fact670 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact776 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic41 _ _ _ fact421 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact777 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic41 _ _ _ fact404 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact778 : ¬(Finite (sp54)) :=
  propLogic41 _ _ _ fact424 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact779 : ¬(Countable (sp54)) :=
  propLogic41 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact780 : FirstCountableTopology (sp54) :=
  propLogic45 _ _ _ fact430 Shared02.fact685 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact781 : ¬(SecondCountableTopology (sp54)) :=
  propLogic41 _ _ _ fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact782 : ¬(BaireSpace (sp54)) :=
  propLogic43 _ _ _ Shared02.fact877 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact783 : T0Space (sp54) :=
  propLogic45 _ _ _ fact438 Shared02.fact703 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact784 : TopologyByExample.TDSpace (sp58) :=
  propLogic64 _ _ _ fact397 Shared02.fact546 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact785 : ¬(T1Space (sp58)) :=
  propLogic38 _ _ _ Shared02.fact548 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact786 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic38 _ _ _ Shared02.fact541 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact787 : ¬(T2Space (sp58)) :=
  propLogic38 _ _ _ Shared02.fact549 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact788 : TopologyByExample.DSpace (sp58) :=
  propLogic64 _ _ _ fact468 Shared02.fact538 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact789 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic38 _ _ _ Shared02.fact550 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact790 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic38 _ _ _ Shared02.fact545 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact791 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic28 _ _ _ fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact792 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic28 _ _ _ fact398 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact793 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic28 _ _ _ fact406 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact794 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic28 _ _ _ fact410 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact795 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic28 _ _ _ fact413 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact796 : ¬(CompactSpace (sp58)) :=
  propLogic28 _ _ _ fact416 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact797 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic28 _ _ _ fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact798 : ¬(PrespectralSpace (sp58)) :=
  propLogic28 _ _ _ fact405 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact799 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic64 _ _ _ fact726 Shared02.fact534 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact800 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic28 _ _ _ fact421 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact801 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic28 _ _ _ fact404 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact802 : ¬(Finite (sp58)) :=
  propLogic28 _ _ _ fact424 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact803 : ¬(Countable (sp58)) :=
  propLogic28 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact804 : FirstCountableTopology (sp58) :=
  propLogic64 _ _ _ fact430 Shared02.fact540 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact805 : ¬(SecondCountableTopology (sp58)) :=
  propLogic28 _ _ _ fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact806 : ¬(BaireSpace (sp58)) :=
  propLogic38 _ _ _ Shared02.fact532 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact807 : T0Space (sp58) :=
  propLogic64 _ _ _ fact438 Shared02.fact547 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact808 : TopologyByExample.TDSpace (sp72) :=
  propLogic32 _ _ _ fact397 Shared03.fact833 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact809 : T1Space (sp72) :=
  propLogic32 _ _ _ fact396 Shared03.fact804 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact810 : ¬(TopologyByExample.KCSpace (sp72)) :=
  propLogic29 _ _ _ Shared03.fact870 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact811 : ¬(T2Space (sp72)) :=
  propLogic29 _ _ _ Shared03.fact882 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact812 : TopologyByExample.DSpace (sp72) :=
  propLogic32 _ _ _ fact468 Shared03.fact805 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact813 : ¬(TopologyByExample.WellFilteredSpace (sp72)) :=
  propLogic29 _ _ _ Shared03.fact806 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact814 : ¬(TopologyByExample.SoberSpace (sp72)) :=
  propLogic29 _ _ _ Shared03.fact807 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact815 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic29 _ _ _ Shared03.fact801 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact816 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  propLogic29 _ _ _ Shared03.fact834 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact817 : ¬(TopologyByExample.BSpace (sp72)) :=
  propLogic29 _ _ _ Shared03.fact809 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact818 : ¬(TopologyByExample.CSpace (sp72)) :=
  propLogic29 _ _ _ Shared03.fact808 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact819 : ¬(TopologyByExample.CoreCompactSpace (sp72)) :=
  propLogic35 _ _ _ fact413 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact820 : ¬(CompactSpace (sp72)) :=
  propLogic35 _ _ _ fact416 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact821 : ¬(LocallyCompactSpace (sp72)) :=
  propLogic35 _ _ _ fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact822 : ¬(PrespectralSpace (sp72)) :=
  propLogic35 _ _ _ fact405 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact823 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic32 _ _ _ fact726 Shared02.fact327 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact824 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic35 _ _ _ fact421 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact825 : ¬(ZeroDimensionalSpace (sp72)) :=
  propLogic29 _ _ _ Shared03.fact886 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact826 : ¬(Finite (sp72)) :=
  propLogic29 _ _ _ Shared03.fact866 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact827 : ¬(Countable (sp72)) :=
  propLogic35 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact828 : FirstCountableTopology (sp72) :=
  propLogic32 _ _ _ fact430 Shared03.fact830 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact829 : ¬(SecondCountableTopology (sp72)) :=
  propLogic35 _ _ _ fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact830 : ¬(BaireSpace (sp72)) :=
  propLogic29 _ _ _ Shared03.fact814 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact831 : T0Space (sp72) :=
  propLogic32 _ _ _ fact438 Shared03.fact839 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact832 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic31 _ _ fact711 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition833 : Nonempty (sp67) := by
  have h1715 : Nonempty TopologyByExample.HalfDisc := condition477
  let : Nonempty TopologyByExample.HalfDisc := h1715
  have h1714 : Nonempty (sp67) := inferInstance
  exact h1714
private theorem fact834 : ¬(T1Space (sp48)) :=
  have _h1716 : Nonempty (sp67) := condition833
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact835 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h1719 : Nonempty (sp67) := condition833
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact836 : ¬(T2Space (sp48)) :=
  have _h1722 : Nonempty (sp67) := condition833
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact837 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic31 _ _ fact715 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact838 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic31 _ _ fact716 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact839 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic31 _ _ fact717 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact840 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic31 _ _ fact718 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact841 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic31 _ _ fact719 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact842 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic31 _ _ fact720 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact843 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic31 _ _ fact721 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact844 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic31 _ _ fact722 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact845 : CompactSpace (sp48) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact846 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic31 _ _ fact724 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact847 : ¬(PrespectralSpace (sp48)) :=
  propLogic31 _ _ fact725 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact848 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic33 _ _ fact727 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact849 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic31 _ _ fact728 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact850 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h1751 : Nonempty (sp67) := condition833
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact851 : ¬(Finite (sp48)) :=
  propLogic31 _ _ fact730 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact852 : ¬(Countable (sp48)) :=
  propLogic31 _ _ fact731 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact853 : FirstCountableTopology (sp48) :=
  propLogic33 _ _ fact732 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact854 : ¬(SecondCountableTopology (sp48)) :=
  propLogic31 _ _ fact733 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact855 : ¬(BaireSpace (sp48)) :=
  propLogic31 _ _ fact734 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact856 : T0Space (sp48) :=
  propLogic33 _ _ fact735 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact857 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic31 _ _ fact760 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition858 : Nonempty (sp54) := by
  have h1769 : Nonempty TopologyByExample.HalfDisc := condition477
  let : Nonempty TopologyByExample.HalfDisc := h1769
  have h1768 : Nonempty (sp54) := inferInstance
  exact h1768
private theorem fact859 : ¬(T1Space (sp32)) :=
  have _h1770 : Nonempty (sp54) := condition858
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact860 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h1773 : Nonempty (sp54) := condition858
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact861 : ¬(T2Space (sp32)) :=
  have _h1776 : Nonempty (sp54) := condition858
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact862 : TopologyByExample.DSpace (sp32) :=
  propLogic33 _ _ fact764 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact863 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic31 _ _ fact765 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact864 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic31 _ _ fact766 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact865 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic31 _ _ fact767 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact866 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic31 _ _ fact768 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact867 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic31 _ _ fact769 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact868 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic31 _ _ fact770 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact869 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic31 _ _ fact771 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact870 : CompactSpace (sp32) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact871 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic31 _ _ fact773 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact872 : ¬(PrespectralSpace (sp32)) :=
  propLogic31 _ _ fact774 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact873 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic33 _ _ fact775 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact874 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic31 _ _ fact776 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact875 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h1805 : Nonempty (sp54) := condition858
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact876 : ¬(Finite (sp32)) :=
  propLogic31 _ _ fact778 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact877 : ¬(Countable (sp32)) :=
  propLogic31 _ _ fact779 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact878 : FirstCountableTopology (sp32) :=
  propLogic33 _ _ fact780 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact879 : ¬(SecondCountableTopology (sp32)) :=
  propLogic31 _ _ fact781 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact880 : ¬(BaireSpace (sp32)) :=
  propLogic31 _ _ fact782 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact881 : T0Space (sp32) :=
  propLogic33 _ _ fact783 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact882 : TopologyByExample.TDSpace (sp59) :=
  propLogic33 _ _ fact808 («conditional_rule.open-extension-t-d» (X := (sp72)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition883 : Nonempty (sp72) := by
  have h1823 : Nonempty TopologyByExample.HalfDisc := condition477
  let : Nonempty TopologyByExample.HalfDisc := h1823
  have h1822 : Nonempty (sp72) := inferInstance
  exact h1822
private theorem fact884 : ¬(T1Space (sp59)) :=
  have _h1824 : Nonempty (sp72) := condition883
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp72)))
private theorem fact885 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h1827 : Nonempty (sp72) := condition883
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp72)))
private theorem fact886 : ¬(T2Space (sp59)) :=
  have _h1830 : Nonempty (sp72) := condition883
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp72)))
private theorem fact887 : TopologyByExample.DSpace (sp59) :=
  propLogic33 _ _ fact812 («conditional_rule.open-extension-d-space» (X := (sp72)))
private theorem fact888 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic31 _ _ fact813 («conditional_rule.open-extension-well-filtered» (X := (sp72)))
private theorem fact889 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic31 _ _ fact814 («conditional_rule.open-extension-sober» (X := (sp72)))
private theorem fact890 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic31 _ _ fact815 («conditional_rule.open-extension-alexandrov» (X := (sp72)))
private theorem fact891 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic31 _ _ fact816 («conditional_rule.open-extension-scott» (X := (sp72)))
private theorem fact892 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic31 _ _ fact817 («conditional_rule.open-extension-b-space» (X := (sp72)))
private theorem fact893 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic31 _ _ fact818 («conditional_rule.open-extension-c-space» (X := (sp72)))
private theorem fact894 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic31 _ _ fact819 («conditional_rule.open-extension-core-compact» (X := (sp72)))
private theorem fact895 : CompactSpace (sp59) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp72)))
private theorem fact896 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic31 _ _ fact821 («conditional_rule.open-extension-locally-compact» (X := (sp72)))
private theorem fact897 : ¬(PrespectralSpace (sp59)) :=
  propLogic31 _ _ fact822 («conditional_rule.open-extension-compact-open-basis» (X := (sp72)))
private theorem fact898 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic33 _ _ fact823 («conditional_rule.open-extension-coherent» (X := (sp72)))
private theorem fact899 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic31 _ _ fact824 («conditional_rule.open-extension-noetherian» (X := (sp72)))
private theorem fact900 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h1859 : Nonempty (sp72) := condition883
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp72)))
private theorem fact901 : ¬(Finite (sp59)) :=
  propLogic31 _ _ fact826 («conditional_rule.open-extension-finite» (X := (sp72)))
private theorem fact902 : ¬(Countable (sp59)) :=
  propLogic31 _ _ fact827 («conditional_rule.open-extension-countable» (X := (sp72)))
private theorem fact903 : FirstCountableTopology (sp59) :=
  propLogic33 _ _ fact828 («conditional_rule.open-extension-first-countable» (X := (sp72)))
private theorem fact904 : ¬(SecondCountableTopology (sp59)) :=
  propLogic31 _ _ fact829 («conditional_rule.open-extension-second-countable» (X := (sp72)))
private theorem fact905 : ¬(BaireSpace (sp59)) :=
  propLogic31 _ _ fact830 («conditional_rule.open-extension-baire» (X := (sp72)))
private theorem fact906 : T0Space (sp59) :=
  propLogic33 _ _ fact831 («conditional_rule.open-extension-t0» (X := (sp72)))
private theorem fact907 : TopologyByExample.TDSpace (sp71) :=
  propLogic32 _ _ _ Shared02.fact359 Shared03.fact833 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact908 : T1Space (sp71) :=
  propLogic32 _ _ _ Shared02.fact352 Shared03.fact804 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact909 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic29 _ _ _ Shared03.fact870 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact910 : ¬(T2Space (sp71)) :=
  propLogic29 _ _ _ Shared03.fact882 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact911 : TopologyByExample.DSpace (sp71) :=
  propLogic32 _ _ _ Shared02.fact378 Shared03.fact805 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact912 : ¬(TopologyByExample.WellFilteredSpace (sp71)) :=
  propLogic29 _ _ _ Shared03.fact806 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact913 : ¬(TopologyByExample.SoberSpace (sp71)) :=
  propLogic29 _ _ _ Shared03.fact807 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact914 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic29 _ _ _ Shared03.fact801 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact915 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic29 _ _ _ Shared03.fact834 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact916 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic29 _ _ _ Shared03.fact809 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact917 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic29 _ _ _ Shared03.fact808 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact918 : TopologyByExample.CoreCompactSpace (sp71) :=
  propLogic32 _ _ _ Shared02.fact377 Shared03.fact825 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact919 : CompactSpace (sp71) :=
  propLogic32 _ _ _ Shared02.fact362 Shared03.fact820 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact920 : LocallyCompactSpace (sp71) :=
  propLogic32 _ _ _ Shared02.fact376 Shared03.fact824 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact921 : ¬(PrespectralSpace (sp71)) :=
  propLogic35 _ _ _ Shared02.fact375 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact922 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic32 _ _ _ Shared02.fact368 Shared02.fact327 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact923 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic35 _ _ _ Shared02.fact383 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact924 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic29 _ _ _ Shared03.fact886 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact925 : ¬(Finite (sp71)) :=
  propLogic29 _ _ _ Shared03.fact866 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact926 : ¬(Countable (sp71)) :=
  propLogic35 _ _ _ Shared02.fact356 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact927 : FirstCountableTopology (sp71) :=
  propLogic32 _ _ _ Shared02.fact381 Shared03.fact830 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact928 : ¬(SecondCountableTopology (sp71)) :=
  propLogic35 _ _ _ Shared02.fact379 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact929 : ¬(BaireSpace (sp71)) :=
  propLogic29 _ _ _ Shared03.fact814 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact930 : T0Space (sp71) :=
  propLogic32 _ _ _ Shared02.fact385 Shared03.fact839 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact931 : T2Space TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact932 : T1Space TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact931 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact933 : TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact932 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact934 : TopologyByExample.TDSpace (sp56) :=
  propLogic13 _ _ _ fact933 Shared03.fact755 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition935 : Nonempty TopologyByExample.GillmanJerisonLambda := by
  have h1928 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  exact h1928
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition936 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1930 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1930
private theorem fact937 : ¬(T1Space (sp56)) :=
  have _h1929 : Nonempty TopologyByExample.GillmanJerisonLambda := condition935
  have _h1931 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic38 _ _ _ Shared00.fact495 («conditional_rule.product-t1» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact938 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h1934 : Nonempty TopologyByExample.GillmanJerisonLambda := condition935
  have _h1935 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic69 _ _ _ Shared00.fact489 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact939 : ¬(T2Space (sp56)) :=
  have _h1938 : Nonempty TopologyByExample.GillmanJerisonLambda := condition935
  have _h1939 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic38 _ _ _ Shared00.fact496 («conditional_rule.product-t2» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact940 : TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact932 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact941 : TopologyByExample.DSpace (sp56) :=
  propLogic13 _ _ _ fact940 Shared03.fact713 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact942 : TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact931 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact943 : TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic6 _ _ fact942 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact944 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic13 _ _ _ fact943 Shared03.fact715 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact945 : TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact931 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact946 : TopologyByExample.SoberSpace (sp56) :=
  propLogic13 _ _ _ fact945 Shared03.fact714 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact947 : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
private theorem fact948 : ¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact947 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact949 : ¬(AlexandrovDiscrete (sp56)) :=
  have _h1958 : Nonempty TopologyByExample.GillmanJerisonLambda := condition935
  have _h1959 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic28 _ _ _ fact948 («conditional_rule.product-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact950 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic14 _ _ _ fact933 fact948 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact951 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  have _h1964 : Nonempty TopologyByExample.GillmanJerisonLambda := condition935
  have _h1965 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic47 _ _ _ _ _ fact950 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact952 : ¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic14 _ _ _ fact933 fact948 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact953 : ¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact952 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact954 : ¬(TopologyByExample.BSpace (sp56)) :=
  have _h1972 : Nonempty TopologyByExample.GillmanJerisonLambda := condition935
  have _h1973 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic28 _ _ _ fact953 («conditional_rule.product-b-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact955 : ¬(TopologyByExample.CSpace (sp56)) :=
  have _h1976 : Nonempty TopologyByExample.GillmanJerisonLambda := condition935
  have _h1977 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic28 _ _ _ fact952 («conditional_rule.product-c-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact956 : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact957 : TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact956 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact958 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic13 _ _ _ fact957 Shared03.fact131 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact959 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
private theorem fact960 : ¬(CountablyCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact959 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact961 : ¬(CompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact960 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact962 : ¬(CompactSpace (sp56)) :=
  have _h1988 : Nonempty TopologyByExample.GillmanJerisonLambda := condition935
  have _h1989 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic28 _ _ _ fact961 («conditional_rule.product-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact963 : LocallyCompactSpace (sp56) :=
  propLogic13 _ _ _ fact956 Shared03.fact130 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact964 : PreconnectedSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact965 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
private theorem fact966 : ¬(IndiscreteTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact965 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact967 : ¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic27 _ _ _ fact964 fact966 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact968 : ¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic7 _ _ _ fact942 fact967 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact969 : ¬(PrespectralSpace (sp56)) :=
  have _h2000 : Nonempty TopologyByExample.GillmanJerisonLambda := condition935
  have _h2001 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic28 _ _ _ fact968 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact970 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  have _h2004 : Nonempty TopologyByExample.GillmanJerisonLambda := condition935
  have _h2005 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic42 _ _ _ _ _ Shared03.fact108 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact971 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic5 _ _ fact961 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact972 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  have _h2010 : Nonempty TopologyByExample.GillmanJerisonLambda := condition935
  have _h2011 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic28 _ _ _ fact971 («conditional_rule.product-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact973 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2014 : Nonempty TopologyByExample.GillmanJerisonLambda := condition935
  have _h2015 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic28 _ _ _ fact967 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact974 : ¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic5 _ _ fact947 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact975 : ¬(Finite TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact974 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact976 : ¬(Finite (sp56)) :=
  have _h2022 : Nonempty TopologyByExample.GillmanJerisonLambda := condition935
  have _h2023 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic28 _ _ _ fact975 («conditional_rule.product-finite» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact977 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_totallyPathDisconnectedSpace
private theorem fact978 : ¬(Countable TopologyByExample.GillmanJerisonLambda) :=
  propLogic48 _ _ _ fact932 fact977 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact979 : ¬(Countable (sp56)) :=
  have _h2028 : Nonempty TopologyByExample.GillmanJerisonLambda := condition935
  have _h2029 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic28 _ _ _ fact978 («conditional_rule.product-countable» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact980 : ¬(FirstCountableTopology (sp56)) :=
  have _h2032 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic19 _ _ fact947 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact981 : ¬(SecondCountableTopology (sp56)) :=
  have _h2035 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic19 _ _ fact974 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact982 : WeaklyLocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic6 _ _ fact956 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact983 : RegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic13 _ _ _ fact931 fact982 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact984 : BaireSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic13 _ _ _ fact983 fact982 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact985 : BaireSpace (sp56) :=
  have _h2044 : Nonempty TopologyByExample.GillmanJerisonLambda := condition935
  have _h2045 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic65 _ _ _ _ _ _ _ fact984 Shared03.fact130 Shared03.fact715 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact986 : T0Space TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact932 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact987 : T0Space (sp56) :=
  propLogic13 _ _ _ fact986 Shared03.fact199 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact988 : TopologyByExample.TDSpace (sp63) :=
  propLogic22 _ _ fact933 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact989 : ¬(T1Space (sp63)) :=
  have _h2054 : Nonempty TopologyByExample.GillmanJerisonLambda := condition935
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact990 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h2057 : Nonempty TopologyByExample.GillmanJerisonLambda := condition935
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact991 : ¬(T2Space (sp63)) :=
  have _h2060 : Nonempty TopologyByExample.GillmanJerisonLambda := condition935
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact992 : TopologyByExample.DSpace (sp63) :=
  propLogic22 _ _ fact940 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact993 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic22 _ _ fact943 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact994 : TopologyByExample.SoberSpace (sp63) :=
  propLogic22 _ _ fact945 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact995 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic19 _ _ fact948 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact996 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic109 _ _ _ fact950 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact997 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic18 _ _ fact953 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact998 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic18 _ _ fact952 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact999 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic22 _ _ fact957 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1000 : ¬(CompactSpace (sp63)) :=
  propLogic18 _ _ fact961 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1001 : LocallyCompactSpace (sp63) :=
  propLogic22 _ _ fact956 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1002 : ¬(PrespectralSpace (sp63)) :=
  propLogic18 _ _ fact968 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1003 : TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact942 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1004 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic22 _ _ fact1003 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1005 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic18 _ _ fact971 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1006 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h2091 : Nonempty TopologyByExample.GillmanJerisonLambda := condition935
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1007 : ¬(Finite (sp63)) :=
  propLogic18 _ _ fact975 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1008 : ¬(Countable (sp63)) :=
  propLogic18 _ _ fact978 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1009 : ¬(FirstCountableTopology (sp63)) :=
  propLogic18 _ _ fact947 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1010 : ¬(SecondCountableTopology (sp63)) :=
  propLogic18 _ _ fact974 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1011 : BaireSpace (sp63) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1012 : T0Space (sp63) :=
  propLogic22 _ _ fact986 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1013 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic31 _ _ fact225 («conditional_rule.closed-extension-t-d» (X := (sp16)))
private theorem fact1014 : ¬(T1Space (sp4)) :=
  have _h2108 : Nonempty (sp16) := condition301
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp16)))
private theorem fact1015 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h2111 : Nonempty (sp16) := condition301
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp16)))
private theorem fact1016 : ¬(T2Space (sp4)) :=
  have _h2114 : Nonempty (sp16) := condition301
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp16)))
private theorem fact1017 : TopologyByExample.DSpace (sp4) :=
  propLogic33 _ _ fact229 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1018 : TopologyByExample.WellFilteredSpace (sp4) :=
  propLogic33 _ _ fact230 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1019 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic31 _ _ fact231 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1020 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic30 _ _ fact232 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1021 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic36 _ _ _ fact233 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1022 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic31 _ _ fact234 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1023 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic31 _ _ fact235 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1024 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic31 _ _ fact236 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1025 : ¬(CompactSpace (sp4)) :=
  propLogic31 _ _ fact237 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1026 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic31 _ _ fact238 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1027 : ¬(PrespectralSpace (sp4)) :=
  propLogic31 _ _ fact239 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1028 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic31 _ _ fact240 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1029 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic31 _ _ fact241 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1030 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2143 : Nonempty (sp16) := condition301
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact1031 : ¬(Finite (sp4)) :=
  propLogic31 _ _ fact243 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1032 : Countable (sp4) :=
  propLogic33 _ _ fact244 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1033 : ¬(FirstCountableTopology (sp4)) :=
  propLogic31 _ _ fact245 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1034 : ¬(SecondCountableTopology (sp4)) :=
  propLogic31 _ _ fact246 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1035 : BaireSpace (sp4) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1036 : T0Space (sp4) :=
  propLogic33 _ _ fact248 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1037 : TopologyByExample.TDSpace (sp21) :=
  propLogic33 _ _ fact249 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact1038 : ¬(T1Space (sp21)) :=
  have _h2160 : Nonempty (sp50) := condition326
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1039 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h2163 : Nonempty (sp50) := condition326
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1040 : ¬(T2Space (sp21)) :=
  have _h2166 : Nonempty (sp50) := condition326
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1041 : TopologyByExample.DSpace (sp21) :=
  propLogic33 _ _ fact253 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1042 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic33 _ _ fact254 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1043 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic31 _ _ fact255 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1044 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic30 _ _ fact256 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1045 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic36 _ _ _ fact257 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1046 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic31 _ _ fact258 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1047 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic31 _ _ fact259 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1048 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic31 _ _ fact260 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1049 : ¬(CompactSpace (sp21)) :=
  propLogic31 _ _ fact261 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1050 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic31 _ _ fact262 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1051 : ¬(PrespectralSpace (sp21)) :=
  propLogic31 _ _ fact263 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1052 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic31 _ _ fact264 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1053 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic31 _ _ fact265 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1054 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h2195 : Nonempty (sp50) := condition326
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1055 : ¬(Finite (sp21)) :=
  propLogic31 _ _ fact267 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1056 : Countable (sp21) :=
  propLogic33 _ _ fact268 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1057 : ¬(FirstCountableTopology (sp21)) :=
  propLogic31 _ _ fact269 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1058 : ¬(SecondCountableTopology (sp21)) :=
  propLogic31 _ _ fact270 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1059 : BaireSpace (sp21) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1060 : T0Space (sp21) :=
  propLogic33 _ _ fact272 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1061 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic18 _ _ fact297 («conditional_rule.closed-extension-t-d» (X := (sp6)))
private theorem fact1062 : ¬(T1Space (sp0)) :=
  propLogic5 _ _ fact1061 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1063 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic18 _ _ fact316 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact1064 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic5 _ _ fact1063 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1065 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp6)))
private theorem fact1066 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h2222 : Nonempty (sp16) := condition301
  propLogic20 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp16)))
private theorem fact1067 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic19 _ _ fact1066 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp6)))
private theorem fact1068 : ¬(T2Space (sp0)) :=
  propLogic25 _ _ _ fact1065 fact1067 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1069 : TopologyByExample.DSpace (sp0) :=
  propLogic22 _ _ fact305 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1070 : TopologyByExample.WellFilteredSpace (sp0) :=
  propLogic22 _ _ fact306 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1071 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic18 _ _ fact307 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1072 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic19 _ _ fact308 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1073 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic109 _ _ _ fact309 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1074 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic18 _ _ fact310 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1075 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic18 _ _ fact311 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1076 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic18 _ _ fact312 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1077 : CompactSpace (sp0) :=
  propLogic22 _ _ fact313 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1078 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic18 _ _ fact314 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1079 : ¬(PrespectralSpace (sp0)) :=
  propLogic18 _ _ fact315 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1080 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic18 _ _ fact317 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1081 : LocallyPathConnectedSpace (sp0) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp6)))
private theorem fact1082 : LocallyConnectedSpace (sp0) :=
  propLogic0 _ _ fact1081 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp0)))
private theorem fact1083 : CountablyCompactSpace (sp6) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp16)))
private theorem fact1084 : CountablyCompactSpace (sp0) :=
  propLogic22 _ _ fact1083 («conditional_rule.closed-extension-countably-compact» (X := (sp6)))
private theorem fact1085 : ¬(FirstCountableTopology (sp0)) :=
  propLogic18 _ _ fact321 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1086 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic27 _ _ _ fact1084 fact1085 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp0)))
private theorem fact1087 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic27 _ _ _ fact1082 fact1086 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp0)))
private theorem fact1088 : ¬(Finite (sp0)) :=
  propLogic18 _ _ fact319 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1089 : Countable (sp0) :=
  propLogic22 _ _ fact320 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1090 : ¬(SecondCountableTopology (sp0)) :=
  propLogic18 _ _ fact322 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1091 : BaireSpace (sp0) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1092 : T0Space (sp0) :=
  propLogic22 _ _ fact324 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1093 : TopologyByExample.TDSpace (sp8) :=
  propLogic22 _ _ fact325 («conditional_rule.closed-extension-t-d» (X := (sp25)))
private theorem fact1094 : Countable (sp8) :=
  propLogic22 _ _ fact345 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact1095 : TopologyByExample.UltraconnectedSpace (sp25) :=
  propLogic15 _ («conditional_rule.open-extension-ultraconnected» (X := (sp50)))
private theorem fact1096 : TopologyByExample.UltraconnectedSpace (sp8) :=
  propLogic22 _ _ fact1095 («conditional_rule.closed-extension-ultraconnected» (X := (sp25)))
private theorem fact1097 : NormalSpace (sp8) :=
  propLogic0 _ _ fact1096 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp8)))
private theorem fact1098 : CountablyCompactSpace (sp25) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp50)))
private theorem fact1099 : CountablyCompactSpace (sp8) :=
  propLogic22 _ _ fact1098 («conditional_rule.closed-extension-countably-compact» (X := (sp25)))
private theorem fact1100 : ¬(FirstCountableTopology (sp8)) :=
  propLogic18 _ _ fact346 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact1101 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic27 _ _ _ fact1099 fact1100 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp8)))
private theorem fact1102 : ¬(T1Space (sp8)) :=
  propLogic81 _ _ _ _ fact1094 fact1097 fact1101 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp8)))
private theorem fact1103 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic18 _ _ fact341 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact1104 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic5 _ _ fact1103 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp8)))
private theorem fact1105 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp25)))
private theorem fact1106 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp25)) :=
  have _h2303 : Nonempty (sp50) := condition326
  propLogic20 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp50)))
private theorem fact1107 : ¬(TopologyByExample.ArcConnectedSpace (sp8)) :=
  propLogic19 _ _ fact1106 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp25)))
private theorem fact1108 : ¬(T2Space (sp8)) :=
  propLogic25 _ _ _ fact1105 fact1107 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp8)))
private theorem fact1109 : TopologyByExample.DSpace (sp8) :=
  propLogic22 _ _ fact330 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact1110 : TopologyByExample.WellFilteredSpace (sp8) :=
  propLogic22 _ _ fact331 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact1111 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic18 _ _ fact332 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact1112 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic19 _ _ fact333 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact1113 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic109 _ _ _ fact334 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact1114 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic18 _ _ fact335 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact1115 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic18 _ _ fact336 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact1116 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic18 _ _ fact337 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact1117 : CompactSpace (sp8) :=
  propLogic22 _ _ fact338 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact1118 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic18 _ _ fact339 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact1119 : ¬(PrespectralSpace (sp8)) :=
  propLogic18 _ _ fact340 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact1120 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic18 _ _ fact342 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact1121 : LocallyPathConnectedSpace (sp8) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp25)))
private theorem fact1122 : LocallyConnectedSpace (sp8) :=
  propLogic0 _ _ fact1121 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp8)))
private theorem fact1123 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic27 _ _ _ fact1122 fact1101 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp8)))
private theorem fact1124 : ¬(Finite (sp8)) :=
  propLogic18 _ _ fact344 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact1125 : ¬(SecondCountableTopology (sp8)) :=
  propLogic18 _ _ fact347 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact1126 : BaireSpace (sp8) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact1127 : T0Space (sp8) :=
  propLogic22 _ _ fact349 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact1128 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic31 _ _ fact378 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1129 : ¬(T1Space (sp13)) :=
  have _h2348 : Nonempty (sp35) := condition551
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact1130 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2351 : Nonempty (sp35) := condition551
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact1131 : ¬(T2Space (sp13)) :=
  have _h2354 : Nonempty (sp35) := condition551
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact1132 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic31 _ _ fact382 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1133 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic31 _ _ fact383 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1134 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic31 _ _ fact384 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1135 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic30 _ _ fact391 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1136 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic36 _ _ _ fact399 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1137 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic31 _ _ fact407 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1138 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic31 _ _ fact411 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1139 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic31 _ _ fact414 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1140 : ¬(CompactSpace (sp13)) :=
  propLogic31 _ _ fact417 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1141 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic31 _ _ fact418 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1142 : ¬(PrespectralSpace (sp13)) :=
  propLogic31 _ _ fact419 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1143 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic31 _ _ fact420 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1144 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic31 _ _ fact422 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1145 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2383 : Nonempty (sp35) := condition551
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1146 : ¬(Finite (sp13)) :=
  propLogic31 _ _ fact425 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1147 : ¬(Countable (sp13)) :=
  propLogic31 _ _ fact429 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1148 : FirstCountableTopology (sp13) :=
  propLogic33 _ _ fact431 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1149 : ¬(SecondCountableTopology (sp13)) :=
  propLogic31 _ _ fact436 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1150 : BaireSpace (sp13) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1151 : T0Space (sp13) :=
  propLogic33 _ _ fact439 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1152 : TopologyByExample.TDSpace (sp31) :=
  propLogic45 _ _ _ fact397 Shared01.fact685 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1153 : ¬(T1Space (sp31)) :=
  propLogic43 _ _ _ Shared01.fact688 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1154 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic43 _ _ _ Shared01.fact671 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1155 : ¬(T2Space (sp31)) :=
  propLogic43 _ _ _ Shared01.fact690 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1156 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic43 _ _ _ Shared01.fact665 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1157 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic43 _ _ _ Shared01.fact691 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1158 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic43 _ _ _ Shared01.fact682 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1159 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic41 _ _ _ fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1160 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic41 _ _ _ fact398 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1161 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic41 _ _ _ fact406 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1162 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic41 _ _ _ fact410 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1163 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic41 _ _ _ fact413 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1164 : ¬(CompactSpace (sp31)) :=
  propLogic41 _ _ _ fact416 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1165 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic41 _ _ _ fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1166 : ¬(PrespectralSpace (sp31)) :=
  propLogic41 _ _ _ fact405 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1167 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic43 _ _ _ Shared01.fact652 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1168 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic41 _ _ _ fact421 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1169 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic41 _ _ _ fact404 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1170 : ¬(Finite (sp31)) :=
  propLogic41 _ _ _ fact424 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1171 : ¬(Countable (sp31)) :=
  propLogic41 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1172 : FirstCountableTopology (sp31) :=
  propLogic45 _ _ _ fact430 Shared01.fact669 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1173 : ¬(SecondCountableTopology (sp31)) :=
  propLogic41 _ _ _ fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1174 : BaireSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.baireSpace
private theorem fact1175 : BaireSpace (sp31) :=
  propLogic45 _ _ _ fact1174 Shared01.fact650 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1176 : T0Space (sp31) :=
  propLogic45 _ _ _ fact438 Shared01.fact686 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1177 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic31 _ _ fact464 («conditional_rule.closed-extension-t-d» (X := (sp17)))
private theorem fact1178 : ¬(T1Space (sp5)) :=
  have _h2448 : Nonempty (sp17) := condition602
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp17)))
private theorem fact1179 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h2451 : Nonempty (sp17) := condition602
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp17)))
private theorem fact1180 : ¬(T2Space (sp5)) :=
  have _h2454 : Nonempty (sp17) := condition602
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp17)))
private theorem fact1181 : TopologyByExample.DSpace (sp5) :=
  propLogic33 _ _ fact470 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact1182 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic31 _ _ fact471 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact1183 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic31 _ _ fact472 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact1184 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic30 _ _ fact473 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact1185 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic36 _ _ _ fact474 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact1186 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic31 _ _ fact475 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact1187 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic31 _ _ fact476 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact1188 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic31 _ _ fact480 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact1189 : ¬(CompactSpace (sp5)) :=
  propLogic31 _ _ fact482 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact1190 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic31 _ _ fact484 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact1191 : ¬(PrespectralSpace (sp5)) :=
  propLogic31 _ _ fact486 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact1192 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic31 _ _ fact488 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact1193 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic31 _ _ fact490 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact1194 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h2483 : Nonempty (sp17) := condition602
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact1195 : ¬(Finite (sp5)) :=
  propLogic31 _ _ fact492 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact1196 : ¬(Countable (sp5)) :=
  propLogic31 _ _ fact494 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact1197 : FirstCountableTopology (sp5) :=
  propLogic33 _ _ fact496 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact1198 : ¬(SecondCountableTopology (sp5)) :=
  propLogic31 _ _ fact498 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact1199 : BaireSpace (sp5) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact1200 : T0Space (sp5) :=
  propLogic33 _ _ fact501 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact1201 : TopologyByExample.TDSpace (sp22) :=
  propLogic33 _ _ fact526 («conditional_rule.closed-extension-t-d» (X := (sp52)))
private theorem fact1202 : ¬(T1Space (sp22)) :=
  have _h2500 : Nonempty (sp52) := condition627
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1203 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2503 : Nonempty (sp52) := condition627
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1204 : ¬(T2Space (sp22)) :=
  have _h2506 : Nonempty (sp52) := condition627
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1205 : TopologyByExample.DSpace (sp22) :=
  propLogic33 _ _ fact530 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1206 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic31 _ _ fact531 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1207 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic31 _ _ fact532 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1208 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic30 _ _ fact533 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1209 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic36 _ _ _ fact534 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1210 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic31 _ _ fact535 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1211 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic31 _ _ fact536 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1212 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic31 _ _ fact537 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1213 : ¬(CompactSpace (sp22)) :=
  propLogic31 _ _ fact538 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1214 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic31 _ _ fact539 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1215 : ¬(PrespectralSpace (sp22)) :=
  propLogic31 _ _ fact540 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1216 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic31 _ _ fact541 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1217 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic31 _ _ fact542 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1218 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2535 : Nonempty (sp52) := condition627
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1219 : ¬(Finite (sp22)) :=
  propLogic31 _ _ fact544 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1220 : ¬(Countable (sp22)) :=
  propLogic31 _ _ fact545 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1221 : FirstCountableTopology (sp22) :=
  propLogic33 _ _ fact546 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1222 : ¬(SecondCountableTopology (sp22)) :=
  propLogic31 _ _ fact547 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1223 : BaireSpace (sp22) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1224 : T0Space (sp22) :=
  propLogic33 _ _ fact549 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1225 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic29 _ _ _ Shared03.fact1055 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1226 : ¬(T1Space (sp42)) :=
  propLogic29 _ _ _ Shared03.fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1227 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic29 _ _ _ Shared03.fact1048 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1228 : ¬(T2Space (sp42)) :=
  propLogic29 _ _ _ Shared03.fact1061 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1229 : TopologyByExample.DSpace (sp42) :=
  propLogic32 _ _ _ fact468 Shared03.fact1041 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1230 : TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc :=
  propLogic6 _ _ fact400 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1231 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic32 _ _ _ fact1230 Shared03.fact1063 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1232 : TopologyByExample.SoberSpace (sp42) :=
  propLogic32 _ _ _ fact412 Shared03.fact1054 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1233 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic35 _ _ _ fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1234 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic35 _ _ _ fact398 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1235 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic35 _ _ _ fact406 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1236 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic35 _ _ _ fact410 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1237 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic35 _ _ _ fact413 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1238 : ¬(CompactSpace (sp42)) :=
  propLogic35 _ _ _ fact416 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1239 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic35 _ _ _ fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1240 : ¬(PrespectralSpace (sp42)) :=
  propLogic35 _ _ _ fact405 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1241 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic29 _ _ _ Shared03.fact1033 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1242 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic35 _ _ _ fact421 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1243 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic35 _ _ _ fact404 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1244 : ¬(Finite (sp42)) :=
  propLogic35 _ _ _ fact424 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1245 : ¬(Countable (sp42)) :=
  propLogic35 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1246 : FirstCountableTopology (sp42) :=
  propLogic32 _ _ _ fact430 Shared03.fact1046 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1247 : ¬(SecondCountableTopology (sp42)) :=
  propLogic35 _ _ _ fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1248 : BaireSpace (sp42) :=
  propLogic32 _ _ _ fact1174 Shared03.fact1026 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1249 : T0Space (sp42) :=
  propLogic32 _ _ _ fact438 Shared03.fact1057 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1250 : TopologyByExample.TDSpace (sp61) :=
  propLogic13 _ _ _ fact397 Shared03.fact755 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1251 : ¬(T1Space (sp61)) :=
  have _h2602 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2603 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic38 _ _ _ Shared00.fact495 («conditional_rule.product-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1252 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h2606 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2607 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic69 _ _ _ Shared00.fact489 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1253 : ¬(T2Space (sp61)) :=
  have _h2610 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2611 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic38 _ _ _ Shared00.fact496 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1254 : TopologyByExample.DSpace (sp61) :=
  propLogic13 _ _ _ fact468 Shared03.fact713 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1255 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic13 _ _ _ fact1230 Shared03.fact715 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1256 : TopologyByExample.SoberSpace (sp61) :=
  propLogic13 _ _ _ fact412 Shared03.fact714 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1257 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h2620 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2621 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic28 _ _ _ fact390 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1258 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h2624 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2625 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic47 _ _ _ _ _ fact398 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1259 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h2628 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2629 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic28 _ _ _ fact406 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1260 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h2632 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2633 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic28 _ _ _ fact410 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1261 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  have _h2636 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2637 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic28 _ _ _ fact413 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1262 : ¬(CompactSpace (sp61)) :=
  have _h2640 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2641 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic28 _ _ _ fact416 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1263 : ¬(LocallyCompactSpace (sp61)) :=
  have _h2644 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2645 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic67 _ _ _ fact409 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1264 : ¬(PrespectralSpace (sp61)) :=
  have _h2648 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2649 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic28 _ _ _ fact405 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1265 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  have _h2652 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2653 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic42 _ _ _ _ _ Shared03.fact108 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1266 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h2656 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2657 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic28 _ _ _ fact421 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1267 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h2660 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2661 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic28 _ _ _ fact404 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1268 : ¬(Finite (sp61)) :=
  have _h2664 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2665 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic28 _ _ _ fact424 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1269 : ¬(Countable (sp61)) :=
  have _h2668 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2669 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic28 _ _ _ fact428 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1270 : FirstCountableTopology (sp61) :=
  propLogic13 _ _ _ fact430 Shared03.fact740 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1271 : ¬(SecondCountableTopology (sp61)) :=
  have _h2674 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic19 _ _ fact435 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1272 : BaireSpace (sp61) :=
  have _h2677 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2678 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition936
  propLogic65 _ _ _ _ _ _ _ fact1174 Shared03.fact130 Shared03.fact715 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1273 : T0Space (sp61) :=
  propLogic13 _ _ _ fact438 Shared03.fact199 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1274 : TopologyByExample.TDSpace (sp64) :=
  propLogic77 _ _ _ fact397 Shared03.fact697 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1275 : T1Space (sp64) :=
  propLogic77 _ _ _ fact396 Shared03.fact654 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1276 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h2687 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2688 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic79 _ _ _ Shared03.fact685 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1277 : ¬(T2Space (sp64)) :=
  have _h2691 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2692 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic29 _ _ _ Shared03.fact702 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1278 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic77 _ _ _ fact1230 Shared02.fact35 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1279 : TopologyByExample.SoberSpace (sp64) :=
  propLogic77 _ _ _ fact412 Shared02.fact34 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1280 : ¬(AlexandrovDiscrete (sp64)) :=
  have _h2699 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2700 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic29 _ _ _ Shared03.fact657 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1281 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  have _h2703 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2704 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic95 _ _ _ _ _ Shared03.fact690 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1282 : ¬(TopologyByExample.BSpace (sp64)) :=
  have _h2707 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2708 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic29 _ _ _ Shared03.fact661 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1283 : ¬(TopologyByExample.CSpace (sp64)) :=
  have _h2711 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2712 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic29 _ _ _ Shared03.fact660 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1284 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h2715 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2716 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic29 _ _ _ Shared03.fact655 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1285 : ¬(Finite (sp64)) :=
  have _h2719 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2720 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic29 _ _ _ Shared03.fact679 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1286 : BaireSpace (sp64) :=
  have _h2723 : Nonempty TopologyByExample.HalfDisc := condition477
  have _h2724 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic74 _ _ _ _ _ _ _ fact1174 Shared03.fact673 Shared02.fact35 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1287 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic18 _ _ fact550 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact1288 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic18 _ _ fact555 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1289 : ¬(T1Space (sp2)) :=
  propLogic5 _ _ fact1288 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp2)))
private theorem fact1290 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic18 _ _ fact566 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1291 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic5 _ _ fact1290 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact1292 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact1293 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have _h2741 : Nonempty (sp35) := condition551
  propLogic20 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp35)))
private theorem fact1294 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic19 _ _ fact1293 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact1295 : ¬(T2Space (sp2)) :=
  propLogic25 _ _ _ fact1292 fact1294 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1296 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic18 _ _ fact556 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1297 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic18 _ _ fact557 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1298 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic19 _ _ fact558 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1299 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic109 _ _ _ fact559 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1300 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic18 _ _ fact560 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1301 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic18 _ _ fact561 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1302 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic18 _ _ fact562 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1303 : CompactSpace (sp2) :=
  propLogic22 _ _ fact563 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1304 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic18 _ _ fact564 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1305 : ¬(PrespectralSpace (sp2)) :=
  propLogic18 _ _ fact565 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1306 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic18 _ _ fact567 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1307 : PreconnectedSpace (sp2) :=
  propLogic0 _ _ fact1292 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact1308 : ¬(SecondCountableTopology (sp2)) :=
  propLogic18 _ _ fact572 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1309 : ¬(IndiscreteTopology (sp2)) :=
  propLogic1 _ _ fact1308 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp2)))
private theorem fact1310 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic27 _ _ _ fact1307 fact1309 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
private theorem fact1311 : ¬(Finite (sp2)) :=
  propLogic18 _ _ fact569 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1312 : ¬(Countable (sp2)) :=
  propLogic18 _ _ fact570 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1313 : FirstCountableTopology (sp2) :=
  propLogic22 _ _ fact571 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1314 : BaireSpace (sp2) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1315 : T0Space (sp2) :=
  propLogic22 _ _ fact574 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1316 : TopologyByExample.TDSpace (sp12) :=
  propLogic33 _ _ fact1152 («conditional_rule.open-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1317 : Nonempty (sp31) := by
  have h2789 : Nonempty TopologyByExample.HalfDisc := condition477
  let : Nonempty TopologyByExample.HalfDisc := h2789
  have h2788 : Nonempty (sp31) := inferInstance
  exact h2788
private theorem fact1318 : ¬(T1Space (sp12)) :=
  have _h2790 : Nonempty (sp31) := condition1317
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp31)))
private theorem fact1319 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2793 : Nonempty (sp31) := condition1317
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp31)))
private theorem fact1320 : ¬(T2Space (sp12)) :=
  have _h2796 : Nonempty (sp31) := condition1317
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp31)))
private theorem fact1321 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic31 _ _ fact1156 («conditional_rule.open-extension-d-space» (X := (sp31)))
private theorem fact1322 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic31 _ _ fact1157 («conditional_rule.open-extension-well-filtered» (X := (sp31)))
private theorem fact1323 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic31 _ _ fact1158 («conditional_rule.open-extension-sober» (X := (sp31)))
private theorem fact1324 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic31 _ _ fact1159 («conditional_rule.open-extension-alexandrov» (X := (sp31)))
private theorem fact1325 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic31 _ _ fact1160 («conditional_rule.open-extension-scott» (X := (sp31)))
private theorem fact1326 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic31 _ _ fact1161 («conditional_rule.open-extension-b-space» (X := (sp31)))
private theorem fact1327 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic31 _ _ fact1162 («conditional_rule.open-extension-c-space» (X := (sp31)))
private theorem fact1328 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic31 _ _ fact1163 («conditional_rule.open-extension-core-compact» (X := (sp31)))
private theorem fact1329 : CompactSpace (sp12) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp31)))
private theorem fact1330 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic31 _ _ fact1165 («conditional_rule.open-extension-locally-compact» (X := (sp31)))
private theorem fact1331 : ¬(PrespectralSpace (sp12)) :=
  propLogic31 _ _ fact1166 («conditional_rule.open-extension-compact-open-basis» (X := (sp31)))
private theorem fact1332 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic31 _ _ fact1167 («conditional_rule.open-extension-coherent» (X := (sp31)))
private theorem fact1333 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic31 _ _ fact1168 («conditional_rule.open-extension-noetherian» (X := (sp31)))
private theorem fact1334 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2825 : Nonempty (sp31) := condition1317
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1335 : ¬(Finite (sp12)) :=
  propLogic31 _ _ fact1170 («conditional_rule.open-extension-finite» (X := (sp31)))
private theorem fact1336 : ¬(Countable (sp12)) :=
  propLogic31 _ _ fact1171 («conditional_rule.open-extension-countable» (X := (sp31)))
private theorem fact1337 : FirstCountableTopology (sp12) :=
  propLogic33 _ _ fact1172 («conditional_rule.open-extension-first-countable» (X := (sp31)))
private theorem fact1338 : ¬(SecondCountableTopology (sp12)) :=
  propLogic31 _ _ fact1173 («conditional_rule.open-extension-second-countable» (X := (sp31)))
private theorem fact1339 : BaireSpace (sp12) :=
  propLogic33 _ _ fact1175 («conditional_rule.open-extension-baire» (X := (sp31)))
private theorem fact1340 : T0Space (sp12) :=
  propLogic33 _ _ fact1176 («conditional_rule.open-extension-t0» (X := (sp31)))
private theorem fact1341 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic18 _ _ fact600 («conditional_rule.closed-extension-t-d» (X := (sp7)))
private theorem fact1342 : ¬(T1Space (sp1)) :=
  propLogic5 _ _ fact1341 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp1)))
private theorem fact1343 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic18 _ _ fact617 («conditional_rule.closed-extension-coherent» (X := (sp7)))
private theorem fact1344 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic5 _ _ fact1343 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1345 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp7)))
private theorem fact1346 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h2852 : Nonempty (sp17) := condition602
  propLogic20 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp17)))
private theorem fact1347 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic19 _ _ fact1346 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp7)))
private theorem fact1348 : ¬(T2Space (sp1)) :=
  propLogic25 _ _ _ fact1345 fact1347 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1349 : TopologyByExample.DSpace (sp1) :=
  propLogic22 _ _ fact606 («conditional_rule.closed-extension-d-space» (X := (sp7)))
private theorem fact1350 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic18 _ _ fact607 («conditional_rule.closed-extension-well-filtered» (X := (sp7)))
private theorem fact1351 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic18 _ _ fact608 («conditional_rule.closed-extension-sober» (X := (sp7)))
private theorem fact1352 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic19 _ _ fact609 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp7)))
private theorem fact1353 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic109 _ _ _ fact610 («conditional_rule.closed-extension-scott» (X := (sp7)))
private theorem fact1354 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic18 _ _ fact611 («conditional_rule.closed-extension-b-space» (X := (sp7)))
private theorem fact1355 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic18 _ _ fact612 («conditional_rule.closed-extension-c-space» (X := (sp7)))
private theorem fact1356 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic18 _ _ fact613 («conditional_rule.closed-extension-core-compact» (X := (sp7)))
private theorem fact1357 : CompactSpace (sp1) :=
  propLogic22 _ _ fact614 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact1358 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic18 _ _ fact615 («conditional_rule.closed-extension-locally-compact» (X := (sp7)))
private theorem fact1359 : ¬(PrespectralSpace (sp1)) :=
  propLogic18 _ _ fact616 («conditional_rule.closed-extension-compact-open-basis» (X := (sp7)))
private theorem fact1360 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic18 _ _ fact618 («conditional_rule.closed-extension-noetherian» (X := (sp7)))
private theorem fact1361 : PreconnectedSpace (sp1) :=
  propLogic0 _ _ fact1345 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact1362 : ¬(SecondCountableTopology (sp1)) :=
  propLogic18 _ _ fact623 («conditional_rule.closed-extension-second-countable» (X := (sp7)))
private theorem fact1363 : ¬(IndiscreteTopology (sp1)) :=
  propLogic1 _ _ fact1362 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp1)))
private theorem fact1364 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic27 _ _ _ fact1361 fact1363 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp1)))
private theorem fact1365 : ¬(Finite (sp1)) :=
  propLogic18 _ _ fact620 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact1366 : ¬(Countable (sp1)) :=
  propLogic18 _ _ fact621 («conditional_rule.closed-extension-countable» (X := (sp7)))
private theorem fact1367 : FirstCountableTopology (sp1) :=
  propLogic22 _ _ fact622 («conditional_rule.closed-extension-first-countable» (X := (sp7)))
private theorem fact1368 : BaireSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp7)))
private theorem fact1369 : T0Space (sp1) :=
  propLogic22 _ _ fact625 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact1370 : TopologyByExample.TDSpace (sp9) :=
  propLogic22 _ _ fact626 («conditional_rule.closed-extension-t-d» (X := (sp28)))
private theorem fact1371 : TopologyByExample.PathPreconnectedSpace (sp9) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp28)))
private theorem fact1372 : PreconnectedSpace (sp9) :=
  propLogic0 _ _ fact1371 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp9)))
private theorem fact1373 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic15 _ («conditional_rule.closed-extension-isolated-point» (X := (sp28)))
private theorem fact1374 : PreconnectedSpace (sp28) :=
  propLogic15 _ («conditional_rule.open-extension-connected» (X := (sp52)))
private theorem fact1375 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact402 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact1376 : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact1375 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1377 : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic27 _ _ _ fact386 fact1376 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
private theorem fact1378 : ¬(TotallyDisconnectedSpace (sp52)) :=
  propLogic41 _ _ _ fact1377 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1379 : ¬(TopologyByExample.HasDispersionPoint (sp28)) :=
  propLogic121 _ _ fact1378 («conditional_rule.open-extension-dispersion-point» (X := (sp52)))
private theorem fact1380 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
private theorem fact1381 : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogic122 _ _ _ fact1380 fact432 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
private theorem fact1382 : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact1381 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
private theorem fact1383 : ¬(CompletelyNormalSpace (sp52)) :=
  propLogic41 _ _ _ fact1382 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1384 : ¬(CompletelyNormalSpace (sp28)) :=
  propLogic31 _ _ fact1383 («conditional_rule.open-extension-completely-normal» (X := (sp52)))
private theorem fact1385 : ¬(TopologyByExample.BiconnectedSpace (sp28)) :=
  propLogic123 _ _ _ _ fact628 fact1379 fact1384 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp28)) (h1 := h1) (h3 := h3))
private theorem fact1386 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic124 _ _ _ fact1374 fact1385 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp28)))
private theorem fact1387 : ¬(Subsingleton (sp9)) :=
  propLogic5 _ _ fact1386 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp9)))
private theorem fact1388 : ¬(T1Space (sp9)) :=
  propLogic81 _ _ _ _ fact1372 fact1373 fact1387 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp9)))
private theorem fact1389 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic18 _ _ fact642 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1390 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic5 _ _ fact1389 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp9)))
private theorem fact1391 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp28)) :=
  have _h2941 : Nonempty (sp52) := condition627
  propLogic20 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp52)))
private theorem fact1392 : ¬(TopologyByExample.ArcConnectedSpace (sp9)) :=
  propLogic19 _ _ fact1391 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp28)))
private theorem fact1393 : ¬(T2Space (sp9)) :=
  propLogic25 _ _ _ fact1371 fact1392 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp9)))
private theorem fact1394 : TopologyByExample.DSpace (sp9) :=
  propLogic22 _ _ fact631 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1395 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic18 _ _ fact632 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1396 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic18 _ _ fact633 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1397 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic19 _ _ fact634 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1398 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic109 _ _ _ fact635 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1399 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic18 _ _ fact636 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1400 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic18 _ _ fact637 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1401 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic18 _ _ fact638 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1402 : CompactSpace (sp9) :=
  propLogic22 _ _ fact639 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1403 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic18 _ _ fact640 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1404 : ¬(PrespectralSpace (sp9)) :=
  propLogic18 _ _ fact641 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1405 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic18 _ _ fact643 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1406 : ¬(SecondCountableTopology (sp9)) :=
  propLogic18 _ _ fact648 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1407 : ¬(IndiscreteTopology (sp9)) :=
  propLogic1 _ _ fact1406 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp9)))
private theorem fact1408 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic27 _ _ _ fact1372 fact1407 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp9)))
private theorem fact1409 : ¬(Finite (sp9)) :=
  propLogic18 _ _ fact645 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1410 : ¬(Countable (sp9)) :=
  propLogic18 _ _ fact646 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1411 : FirstCountableTopology (sp9) :=
  propLogic22 _ _ fact647 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1412 : BaireSpace (sp9) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1413 : T0Space (sp9) :=
  propLogic22 _ _ fact650 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1414 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic31 _ _ fact1225 («conditional_rule.open-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1415 : Nonempty (sp42) := by
  have h2989 : Nonempty TopologyByExample.HalfDisc := condition477
  let : Nonempty TopologyByExample.HalfDisc := h2989
  have h2988 : Nonempty (sp42) := inferInstance
  exact h2988
private theorem fact1416 : ¬(T1Space (sp20)) :=
  have _h2990 : Nonempty (sp42) := condition1415
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact1417 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h2993 : Nonempty (sp42) := condition1415
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact1418 : ¬(T2Space (sp20)) :=
  have _h2996 : Nonempty (sp42) := condition1415
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact1419 : TopologyByExample.DSpace (sp20) :=
  propLogic33 _ _ fact1229 («conditional_rule.open-extension-d-space» (X := (sp42)))
private theorem fact1420 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic33 _ _ fact1231 («conditional_rule.open-extension-well-filtered» (X := (sp42)))
private theorem fact1421 : TopologyByExample.SoberSpace (sp20) :=
  propLogic33 _ _ fact1232 («conditional_rule.open-extension-sober» (X := (sp42)))
private theorem fact1422 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic31 _ _ fact1233 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact1423 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic31 _ _ fact1234 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact1424 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic31 _ _ fact1235 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact1425 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic31 _ _ fact1236 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact1426 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic31 _ _ fact1237 («conditional_rule.open-extension-core-compact» (X := (sp42)))
private theorem fact1427 : CompactSpace (sp20) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp42)))
private theorem fact1428 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic31 _ _ fact1239 («conditional_rule.open-extension-locally-compact» (X := (sp42)))
private theorem fact1429 : ¬(PrespectralSpace (sp20)) :=
  propLogic31 _ _ fact1240 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact1430 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic31 _ _ fact1241 («conditional_rule.open-extension-coherent» (X := (sp42)))
private theorem fact1431 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic31 _ _ fact1242 («conditional_rule.open-extension-noetherian» (X := (sp42)))
private theorem fact1432 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h3025 : Nonempty (sp42) := condition1415
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1433 : ¬(Finite (sp20)) :=
  propLogic31 _ _ fact1244 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact1434 : ¬(Countable (sp20)) :=
  propLogic31 _ _ fact1245 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact1435 : FirstCountableTopology (sp20) :=
  propLogic33 _ _ fact1246 («conditional_rule.open-extension-first-countable» (X := (sp42)))
private theorem fact1436 : ¬(SecondCountableTopology (sp20)) :=
  propLogic31 _ _ fact1247 («conditional_rule.open-extension-second-countable» (X := (sp42)))
private theorem fact1437 : BaireSpace (sp20) :=
  propLogic33 _ _ fact1248 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact1438 : T0Space (sp20) :=
  propLogic33 _ _ fact1249 («conditional_rule.open-extension-t0» (X := (sp42)))
private theorem fact1439 : TopologyByExample.TDSpace (sp38) :=
  propLogic33 _ _ fact1274 («conditional_rule.open-extension-t-d» (X := (sp64)))
private theorem fact1440 : ¬(T1Space (sp38)) :=
  have _h3042 : Nonempty (sp64) := condition601
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact1441 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h3045 : Nonempty (sp64) := condition601
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact1442 : ¬(T2Space (sp38)) :=
  have _h3048 : Nonempty (sp64) := condition601
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact1443 : TopologyByExample.DSpace (sp38) :=
  propLogic33 _ _ fact469 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact1444 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic33 _ _ fact1278 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact1445 : TopologyByExample.SoberSpace (sp38) :=
  propLogic33 _ _ fact1279 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact1446 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic31 _ _ fact1280 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact1447 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic31 _ _ fact1281 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact1448 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic31 _ _ fact1282 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact1449 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic31 _ _ fact1283 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact1450 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic31 _ _ fact479 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact1451 : CompactSpace (sp38) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact1452 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic31 _ _ fact483 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact1453 : ¬(PrespectralSpace (sp38)) :=
  propLogic31 _ _ fact485 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact1454 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic31 _ _ fact487 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact1455 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic31 _ _ fact489 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact1456 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h3077 : Nonempty (sp64) := condition601
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1457 : ¬(Finite (sp38)) :=
  propLogic31 _ _ fact1285 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact1458 : ¬(Countable (sp38)) :=
  propLogic31 _ _ fact493 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact1459 : FirstCountableTopology (sp38) :=
  propLogic33 _ _ fact495 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact1460 : ¬(SecondCountableTopology (sp38)) :=
  propLogic31 _ _ fact497 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact1461 : BaireSpace (sp38) :=
  propLogic33 _ _ fact1286 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact1462 : T0Space (sp38) :=
  propLogic33 _ _ fact500 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact1463 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic31 _ _ fact651 («conditional_rule.closed-extension-t-d» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1464 : Nonempty (sp62) := by
  have h3096 : Nonempty TopologyByExample.Helly.Space := condition669
  let : Nonempty TopologyByExample.Helly.Space := h3096
  have h3097 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3097
  have h3095 : Nonempty (sp62) := inferInstance
  exact h3095
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1465 : Nonempty (sp15) := by
  have h3098 : Nonempty (sp62) := condition1464
  let : Nonempty (sp62) := h3098
  have h3094 : Nonempty (sp15) := inferInstance
  exact h3094
private theorem fact1466 : ¬(T1Space (sp3)) :=
  have _h3099 : Nonempty (sp15) := condition1465
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp15)))
private theorem fact1467 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h3102 : Nonempty (sp15) := condition1465
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp15)))
private theorem fact1468 : ¬(T2Space (sp3)) :=
  have _h3105 : Nonempty (sp15) := condition1465
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp15)))
private theorem fact1469 : TopologyByExample.DSpace (sp3) :=
  propLogic33 _ _ fact656 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1470 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic31 _ _ fact657 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1471 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic31 _ _ fact658 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1472 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic30 _ _ fact659 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1473 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic36 _ _ _ fact660 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1474 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic31 _ _ fact661 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1475 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic31 _ _ fact662 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1476 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic33 _ _ fact664 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1477 : CompactSpace (sp3) :=
  propLogic33 _ _ fact666 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1478 : LocallyCompactSpace (sp3) :=
  propLogic33 _ _ fact668 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1479 : ¬(PrespectralSpace (sp3)) :=
  propLogic31 _ _ fact671 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1480 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic31 _ _ fact673 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1481 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic31 _ _ fact675 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1482 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h3134 : Nonempty (sp15) := condition1465
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact1483 : ¬(Finite (sp3)) :=
  propLogic31 _ _ fact677 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1484 : ¬(Countable (sp3)) :=
  propLogic31 _ _ fact679 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1485 : FirstCountableTopology (sp3) :=
  propLogic33 _ _ fact681 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1486 : ¬(SecondCountableTopology (sp3)) :=
  propLogic31 _ _ fact683 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1487 : BaireSpace (sp3) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1488 : T0Space (sp3) :=
  propLogic33 _ _ fact686 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1489 : TopologyByExample.TDSpace (sp18) :=
  propLogic33 _ _ fact687 («conditional_rule.closed-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1490 : Nonempty (sp47) := by
  have h3152 : Nonempty TopologyByExample.Helly.Space := condition669
  let : Nonempty TopologyByExample.Helly.Space := h3152
  have h3151 : Nonempty (sp47) := inferInstance
  exact h3151
private theorem fact1491 : ¬(T1Space (sp18)) :=
  have _h3153 : Nonempty (sp47) := condition1490
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1492 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h3156 : Nonempty (sp47) := condition1490
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1493 : ¬(T2Space (sp18)) :=
  have _h3159 : Nonempty (sp47) := condition1490
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1494 : TopologyByExample.DSpace (sp18) :=
  propLogic33 _ _ fact691 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1495 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic31 _ _ fact692 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1496 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic31 _ _ fact693 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1497 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic30 _ _ fact694 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1498 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic36 _ _ _ fact695 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1499 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic31 _ _ fact696 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1500 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic31 _ _ fact697 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1501 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic33 _ _ fact698 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1502 : CompactSpace (sp18) :=
  propLogic33 _ _ fact699 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1503 : LocallyCompactSpace (sp18) :=
  propLogic33 _ _ fact700 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1504 : ¬(PrespectralSpace (sp18)) :=
  propLogic31 _ _ fact701 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1505 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic31 _ _ fact702 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1506 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic31 _ _ fact703 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1507 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h3188 : Nonempty (sp47) := condition1490
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1508 : ¬(Finite (sp18)) :=
  propLogic31 _ _ fact705 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1509 : ¬(Countable (sp18)) :=
  propLogic31 _ _ fact706 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1510 : FirstCountableTopology (sp18) :=
  propLogic33 _ _ fact707 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1511 : ¬(SecondCountableTopology (sp18)) :=
  propLogic31 _ _ fact708 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1512 : BaireSpace (sp18) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1513 : T0Space (sp18) :=
  propLogic33 _ _ fact710 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1514 : TopologyByExample.TDSpace (sp62) :=
  propLogic77 _ _ _ Shared02.fact359 Shared03.fact697 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1515 : T1Space (sp62) :=
  propLogic77 _ _ _ Shared02.fact352 Shared03.fact654 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1516 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h3207 : Nonempty TopologyByExample.Helly.Space := condition669
  have _h3208 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic79 _ _ _ Shared03.fact685 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1517 : ¬(T2Space (sp62)) :=
  have _h3211 : Nonempty TopologyByExample.Helly.Space := condition669
  have _h3212 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic29 _ _ _ Shared03.fact702 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1518 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic77 _ _ _ Shared02.fact386 Shared02.fact35 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1519 : TopologyByExample.SoberSpace (sp62) :=
  propLogic77 _ _ _ Shared02.fact382 Shared02.fact34 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1520 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h3219 : Nonempty TopologyByExample.Helly.Space := condition669
  have _h3220 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic29 _ _ _ Shared03.fact657 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1521 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h3223 : Nonempty TopologyByExample.Helly.Space := condition669
  have _h3224 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic95 _ _ _ _ _ Shared03.fact690 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1522 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h3227 : Nonempty TopologyByExample.Helly.Space := condition669
  have _h3228 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic29 _ _ _ Shared03.fact661 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1523 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h3231 : Nonempty TopologyByExample.Helly.Space := condition669
  have _h3232 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic29 _ _ _ Shared03.fact660 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1524 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h3235 : Nonempty TopologyByExample.Helly.Space := condition669
  have _h3236 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic29 _ _ _ Shared03.fact655 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1525 : ¬(Finite (sp62)) :=
  have _h3239 : Nonempty TopologyByExample.Helly.Space := condition669
  have _h3240 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic29 _ _ _ Shared03.fact679 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1526 : BaireSpace (sp62) :=
  have _h3243 : Nonempty TopologyByExample.Helly.Space := condition669
  have _h3244 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition478
  propLogic74 _ _ _ _ _ _ _ Shared02.fact366 Shared03.fact673 Shared02.fact35 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1527 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic31 _ _ fact711 («conditional_rule.closed-extension-t-d» (X := (sp67)))
private theorem fact1528 : ¬(T1Space (sp45)) :=
  have _h3249 : Nonempty (sp67) := condition833
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact1529 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h3252 : Nonempty (sp67) := condition833
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact1530 : ¬(T2Space (sp45)) :=
  have _h3255 : Nonempty (sp67) := condition833
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact1531 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic31 _ _ fact715 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1532 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic31 _ _ fact716 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1533 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic31 _ _ fact717 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1534 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic30 _ _ fact718 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1535 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic36 _ _ _ fact719 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1536 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic31 _ _ fact720 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1537 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic31 _ _ fact721 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1538 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic31 _ _ fact722 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1539 : ¬(CompactSpace (sp45)) :=
  propLogic31 _ _ fact723 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1540 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic31 _ _ fact724 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1541 : ¬(PrespectralSpace (sp45)) :=
  propLogic31 _ _ fact725 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1542 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic33 _ _ fact727 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1543 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic31 _ _ fact728 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1544 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h3284 : Nonempty (sp67) := condition833
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1545 : ¬(Finite (sp45)) :=
  propLogic31 _ _ fact730 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1546 : ¬(Countable (sp45)) :=
  propLogic31 _ _ fact731 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1547 : FirstCountableTopology (sp45) :=
  propLogic33 _ _ fact732 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1548 : ¬(SecondCountableTopology (sp45)) :=
  propLogic31 _ _ fact733 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1549 : BaireSpace (sp45) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1550 : T0Space (sp45) :=
  propLogic33 _ _ fact735 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1551 : TopologyByExample.TDSpace (sp60) :=
  propLogic32 _ _ _ fact397 Shared03.fact754 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1552 : ¬(T1Space (sp60)) :=
  propLogic29 _ _ _ Shared03.fact758 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1553 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic29 _ _ _ Shared03.fact744 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1554 : ¬(T2Space (sp60)) :=
  propLogic29 _ _ _ Shared03.fact760 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1555 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic29 _ _ _ Shared03.fact734 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1556 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic29 _ _ _ Shared03.fact743 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1557 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic29 _ _ _ Shared03.fact752 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1558 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic35 _ _ _ fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1559 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic29 _ _ _ Shared03.fact736 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1560 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic35 _ _ _ fact406 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1561 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic35 _ _ _ fact410 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1562 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic35 _ _ _ fact413 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1563 : ¬(CompactSpace (sp60)) :=
  propLogic35 _ _ _ fact416 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1564 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic35 _ _ _ fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1565 : ¬(PrespectralSpace (sp60)) :=
  propLogic35 _ _ _ fact405 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1566 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic32 _ _ _ fact726 Shared02.fact286 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1567 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic35 _ _ _ fact421 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1568 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic29 _ _ _ Shared03.fact768 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1569 : ¬(Finite (sp60)) :=
  propLogic29 _ _ _ Shared03.fact737 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1570 : ¬(Countable (sp60)) :=
  propLogic29 _ _ _ Shared03.fact732 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1571 : FirstCountableTopology (sp60) :=
  propLogic32 _ _ _ fact430 Shared03.fact739 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1572 : ¬(SecondCountableTopology (sp60)) :=
  propLogic29 _ _ _ Shared03.fact750 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1573 : BaireSpace (sp60) :=
  propLogic32 _ _ _ fact1174 Shared03.fact711 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1574 : T0Space (sp60) :=
  propLogic32 _ _ _ fact438 Shared03.fact742 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1575 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic31 _ _ fact760 («conditional_rule.closed-extension-t-d» (X := (sp54)))
private theorem fact1576 : ¬(T1Space (sp29)) :=
  have _h3349 : Nonempty (sp54) := condition858
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact1577 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h3352 : Nonempty (sp54) := condition858
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact1578 : ¬(T2Space (sp29)) :=
  have _h3355 : Nonempty (sp54) := condition858
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact1579 : TopologyByExample.DSpace (sp29) :=
  propLogic33 _ _ fact764 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1580 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic31 _ _ fact765 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1581 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic31 _ _ fact766 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1582 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic30 _ _ fact767 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1583 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic36 _ _ _ fact768 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1584 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic31 _ _ fact769 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1585 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic31 _ _ fact770 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1586 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic31 _ _ fact771 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1587 : ¬(CompactSpace (sp29)) :=
  propLogic31 _ _ fact772 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1588 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic31 _ _ fact773 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1589 : ¬(PrespectralSpace (sp29)) :=
  propLogic31 _ _ fact774 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1590 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic33 _ _ fact775 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1591 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic31 _ _ fact776 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1592 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h3384 : Nonempty (sp54) := condition858
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1593 : ¬(Finite (sp29)) :=
  propLogic31 _ _ fact778 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1594 : ¬(Countable (sp29)) :=
  propLogic31 _ _ fact779 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1595 : FirstCountableTopology (sp29) :=
  propLogic33 _ _ fact780 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1596 : ¬(SecondCountableTopology (sp29)) :=
  propLogic31 _ _ fact781 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1597 : BaireSpace (sp29) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1598 : T0Space (sp29) :=
  propLogic33 _ _ fact783 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1599 : TopologyByExample.TDSpace (sp57) :=
  propLogic33 _ _ fact808 («conditional_rule.closed-extension-t-d» (X := (sp72)))
private theorem fact1600 : ¬(T1Space (sp57)) :=
  have _h3401 : Nonempty (sp72) := condition883
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp72)))
private theorem fact1601 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h3404 : Nonempty (sp72) := condition883
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp72)))
private theorem fact1602 : ¬(T2Space (sp57)) :=
  have _h3407 : Nonempty (sp72) := condition883
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp72)))
private theorem fact1603 : TopologyByExample.DSpace (sp57) :=
  propLogic33 _ _ fact812 («conditional_rule.closed-extension-d-space» (X := (sp72)))
private theorem fact1604 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic31 _ _ fact813 («conditional_rule.closed-extension-well-filtered» (X := (sp72)))
private theorem fact1605 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic31 _ _ fact814 («conditional_rule.closed-extension-sober» (X := (sp72)))
private theorem fact1606 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic30 _ _ fact815 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp72)))
private theorem fact1607 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic36 _ _ _ fact816 («conditional_rule.closed-extension-scott» (X := (sp72)))
private theorem fact1608 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic31 _ _ fact817 («conditional_rule.closed-extension-b-space» (X := (sp72)))
private theorem fact1609 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic31 _ _ fact818 («conditional_rule.closed-extension-c-space» (X := (sp72)))
private theorem fact1610 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic31 _ _ fact819 («conditional_rule.closed-extension-core-compact» (X := (sp72)))
private theorem fact1611 : ¬(CompactSpace (sp57)) :=
  propLogic31 _ _ fact820 («conditional_rule.closed-extension-compact» (X := (sp72)))
private theorem fact1612 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic31 _ _ fact821 («conditional_rule.closed-extension-locally-compact» (X := (sp72)))
private theorem fact1613 : ¬(PrespectralSpace (sp57)) :=
  propLogic31 _ _ fact822 («conditional_rule.closed-extension-compact-open-basis» (X := (sp72)))
private theorem fact1614 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic33 _ _ fact823 («conditional_rule.closed-extension-coherent» (X := (sp72)))
private theorem fact1615 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic31 _ _ fact824 («conditional_rule.closed-extension-noetherian» (X := (sp72)))
private theorem fact1616 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h3436 : Nonempty (sp72) := condition883
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp72)))
private theorem fact1617 : ¬(Finite (sp57)) :=
  propLogic31 _ _ fact826 («conditional_rule.closed-extension-finite» (X := (sp72)))
private theorem fact1618 : ¬(Countable (sp57)) :=
  propLogic31 _ _ fact827 («conditional_rule.closed-extension-countable» (X := (sp72)))
private theorem fact1619 : FirstCountableTopology (sp57) :=
  propLogic33 _ _ fact828 («conditional_rule.closed-extension-first-countable» (X := (sp72)))
private theorem fact1620 : ¬(SecondCountableTopology (sp57)) :=
  propLogic31 _ _ fact829 («conditional_rule.closed-extension-second-countable» (X := (sp72)))
private theorem fact1621 : BaireSpace (sp57) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp72)))
private theorem fact1622 : T0Space (sp57) :=
  propLogic33 _ _ fact831 («conditional_rule.closed-extension-t0» (X := (sp72)))
private theorem fact1623 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1624 : ¬(T1Space (sp66)) :=
  propLogic38 _ _ _ Shared03.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1625 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1626 : ¬(T2Space (sp66)) :=
  propLogic38 _ _ _ Shared03.fact1060 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1627 : TopologyByExample.DSpace (sp66) :=
  propLogic64 _ _ _ fact468 Shared03.fact1023 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1628 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic64 _ _ _ fact1230 Shared03.fact1025 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1629 : TopologyByExample.SoberSpace (sp66) :=
  propLogic64 _ _ _ fact412 Shared03.fact1024 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1630 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic28 _ _ _ fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1631 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic28 _ _ _ fact398 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1632 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic28 _ _ _ fact406 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1633 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic28 _ _ _ fact410 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1634 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic28 _ _ _ fact413 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1635 : ¬(CompactSpace (sp66)) :=
  propLogic28 _ _ _ fact416 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1636 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic28 _ _ _ fact409 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1637 : ¬(PrespectralSpace (sp66)) :=
  propLogic28 _ _ _ fact405 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1638 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic64 _ _ _ fact726 Shared03.fact1181 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1639 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic28 _ _ _ fact421 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1640 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic28 _ _ _ fact404 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1641 : ¬(Finite (sp66)) :=
  propLogic28 _ _ _ fact424 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1642 : ¬(Countable (sp66)) :=
  propLogic28 _ _ _ fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1643 : FirstCountableTopology (sp66) :=
  propLogic64 _ _ _ fact430 Shared03.fact1045 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1644 : ¬(SecondCountableTopology (sp66)) :=
  propLogic28 _ _ _ fact435 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1645 : BaireSpace (sp66) :=
  propLogic64 _ _ _ fact1174 Shared02.fact450 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1646 : T0Space (sp66) :=
  propLogic64 _ _ _ fact438 Shared03.fact90 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1647 : TopologyByExample.TDSpace (sp69) :=
  propLogic22 _ _ fact397 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1648 : ¬(T1Space (sp69)) :=
  have _h3501 : Nonempty TopologyByExample.HalfDisc := condition477
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1649 : ¬(TopologyByExample.KCSpace (sp69)) :=
  have _h3504 : Nonempty TopologyByExample.HalfDisc := condition477
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1650 : ¬(T2Space (sp69)) :=
  have _h3507 : Nonempty TopologyByExample.HalfDisc := condition477
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1651 : TopologyByExample.DSpace (sp69) :=
  propLogic22 _ _ fact468 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1652 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic22 _ _ fact1230 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1653 : TopologyByExample.SoberSpace (sp69) :=
  propLogic22 _ _ fact412 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1654 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic19 _ _ fact390 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HalfDisc)))
private theorem fact1655 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic109 _ _ _ fact398 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1656 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic18 _ _ fact406 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1657 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic18 _ _ fact410 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1658 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic18 _ _ fact413 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1659 : ¬(CompactSpace (sp69)) :=
  propLogic18 _ _ fact416 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1660 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic18 _ _ fact409 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1661 : ¬(PrespectralSpace (sp69)) :=
  propLogic18 _ _ fact405 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1662 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic22 _ _ fact726 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1663 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic18 _ _ fact421 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1664 : ¬(ZeroDimensionalSpace (sp69)) :=
  have _h3536 : Nonempty TopologyByExample.HalfDisc := condition477
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1665 : ¬(Finite (sp69)) :=
  propLogic18 _ _ fact424 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1666 : ¬(Countable (sp69)) :=
  propLogic18 _ _ fact428 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1667 : FirstCountableTopology (sp69) :=
  propLogic22 _ _ fact430 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1668 : ¬(SecondCountableTopology (sp69)) :=
  propLogic18 _ _ fact435 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1669 : BaireSpace (sp69) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1670 : T0Space (sp69) :=
  propLogic22 _ _ fact438 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1671 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic18 _ _ fact832 («conditional_rule.closed-extension-t-d» (X := (sp48)))
private theorem fact1672 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic18 _ _ fact837 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1673 : ¬(T1Space (sp19)) :=
  propLogic5 _ _ fact1672 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp19)))
private theorem fact1674 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic18 _ _ fact838 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1675 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic1 _ _ fact1674 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp19)))
private theorem fact1676 : TopologyByExample.PathPreconnectedSpace (sp19) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp48)))
private theorem fact1677 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp48)) :=
  have _h3565 : Nonempty (sp67) := condition833
  propLogic20 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp67)))
private theorem fact1678 : ¬(TopologyByExample.ArcConnectedSpace (sp19)) :=
  propLogic19 _ _ fact1677 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp48)))
private theorem fact1679 : ¬(T2Space (sp19)) :=
  propLogic25 _ _ _ fact1676 fact1678 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp19)))
private theorem fact1680 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic18 _ _ fact839 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1681 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic19 _ _ fact840 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1682 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic109 _ _ _ fact841 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1683 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic18 _ _ fact842 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1684 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic18 _ _ fact843 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1685 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic18 _ _ fact844 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1686 : CompactSpace (sp19) :=
  propLogic22 _ _ fact845 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1687 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic18 _ _ fact846 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1688 : ¬(PrespectralSpace (sp19)) :=
  propLogic18 _ _ fact847 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1689 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic22 _ _ fact848 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1690 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic18 _ _ fact849 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1691 : PreconnectedSpace (sp19) :=
  propLogic0 _ _ fact1676 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp19)))
private theorem fact1692 : ¬(SecondCountableTopology (sp19)) :=
  propLogic18 _ _ fact854 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1693 : ¬(IndiscreteTopology (sp19)) :=
  propLogic1 _ _ fact1692 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp19)))
private theorem fact1694 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic27 _ _ _ fact1691 fact1693 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp19)))
private theorem fact1695 : ¬(Finite (sp19)) :=
  propLogic18 _ _ fact851 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1696 : ¬(Countable (sp19)) :=
  propLogic18 _ _ fact852 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1697 : FirstCountableTopology (sp19) :=
  propLogic22 _ _ fact853 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1698 : BaireSpace (sp19) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1699 : T0Space (sp19) :=
  propLogic22 _ _ fact856 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1700 : TopologyByExample.TDSpace (sp34) :=
  propLogic33 _ _ fact1551 («conditional_rule.open-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1701 : Nonempty (sp60) := by
  have h3613 : Nonempty TopologyByExample.HalfDisc := condition477
  let : Nonempty TopologyByExample.HalfDisc := h3613
  have h3612 : Nonempty (sp60) := inferInstance
  exact h3612
private theorem fact1702 : ¬(T1Space (sp34)) :=
  have _h3614 : Nonempty (sp60) := condition1701
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact1703 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h3617 : Nonempty (sp60) := condition1701
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact1704 : ¬(T2Space (sp34)) :=
  have _h3620 : Nonempty (sp60) := condition1701
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact1705 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic31 _ _ fact1555 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact1706 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic31 _ _ fact1556 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact1707 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic31 _ _ fact1557 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact1708 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic31 _ _ fact1558 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact1709 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic31 _ _ fact1559 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact1710 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic31 _ _ fact1560 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact1711 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic31 _ _ fact1561 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact1712 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic31 _ _ fact1562 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact1713 : CompactSpace (sp34) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact1714 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic31 _ _ fact1564 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact1715 : ¬(PrespectralSpace (sp34)) :=
  propLogic31 _ _ fact1565 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact1716 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic33 _ _ fact1566 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact1717 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic31 _ _ fact1567 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact1718 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h3649 : Nonempty (sp60) := condition1701
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact1719 : ¬(Finite (sp34)) :=
  propLogic31 _ _ fact1569 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact1720 : ¬(Countable (sp34)) :=
  propLogic31 _ _ fact1570 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact1721 : FirstCountableTopology (sp34) :=
  propLogic33 _ _ fact1571 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact1722 : ¬(SecondCountableTopology (sp34)) :=
  propLogic31 _ _ fact1572 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact1723 : BaireSpace (sp34) :=
  propLogic33 _ _ fact1573 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact1724 : T0Space (sp34) :=
  propLogic33 _ _ fact1574 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact1725 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic18 _ _ fact857 («conditional_rule.closed-extension-t-d» (X := (sp32)))
private theorem fact1726 : ¬(T1Space (sp11)) :=
  propLogic5 _ _ fact1725 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp11)))
private theorem fact1727 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic18 _ _ fact863 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1728 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic1 _ _ fact1727 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp11)))
private theorem fact1729 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp32)))
private theorem fact1730 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp32)) :=
  have _h3676 : Nonempty (sp54) := condition858
  propLogic20 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp54)))
private theorem fact1731 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic19 _ _ fact1730 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp32)))
private theorem fact1732 : ¬(T2Space (sp11)) :=
  propLogic25 _ _ _ fact1729 fact1731 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact1733 : TopologyByExample.DSpace (sp11) :=
  propLogic22 _ _ fact862 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1734 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic18 _ _ fact864 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1735 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic19 _ _ fact865 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1736 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic109 _ _ _ fact866 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1737 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic18 _ _ fact867 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1738 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic18 _ _ fact868 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1739 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic18 _ _ fact869 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1740 : CompactSpace (sp11) :=
  propLogic22 _ _ fact870 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1741 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic18 _ _ fact871 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1742 : ¬(PrespectralSpace (sp11)) :=
  propLogic18 _ _ fact872 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1743 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic22 _ _ fact873 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1744 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic18 _ _ fact874 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1745 : PreconnectedSpace (sp11) :=
  propLogic0 _ _ fact1729 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp11)))
private theorem fact1746 : ¬(SecondCountableTopology (sp11)) :=
  propLogic18 _ _ fact879 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1747 : ¬(IndiscreteTopology (sp11)) :=
  propLogic1 _ _ fact1746 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp11)))
private theorem fact1748 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic27 _ _ _ fact1745 fact1747 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp11)))
private theorem fact1749 : ¬(Finite (sp11)) :=
  propLogic18 _ _ fact876 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1750 : ¬(Countable (sp11)) :=
  propLogic18 _ _ fact877 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1751 : FirstCountableTopology (sp11) :=
  propLogic22 _ _ fact878 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1752 : BaireSpace (sp11) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1753 : T0Space (sp11) :=
  propLogic22 _ _ fact881 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1754 : TopologyByExample.TDSpace (sp33) :=
  propLogic22 _ _ fact882 («conditional_rule.closed-extension-t-d» (X := (sp59)))
private theorem fact1755 : TopologyByExample.PathPreconnectedSpace (sp33) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp59)))
private theorem fact1756 : PreconnectedSpace (sp33) :=
  propLogic0 _ _ fact1755 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp33)))
private theorem fact1757 : TopologyByExample.HasIsolatedPoint (sp33) :=
  propLogic15 _ («conditional_rule.closed-extension-isolated-point» (X := (sp59)))
private theorem fact1758 : PreconnectedSpace (sp59) :=
  propLogic15 _ («conditional_rule.open-extension-connected» (X := (sp72)))
private theorem fact1759 : ¬(TotallyDisconnectedSpace (sp72)) :=
  propLogic29 _ _ _ Shared02.fact349 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1760 : ¬(TopologyByExample.HasDispersionPoint (sp59)) :=
  propLogic121 _ _ fact1759 («conditional_rule.open-extension-dispersion-point» (X := (sp72)))
private theorem fact1761 : ¬(CompletelyNormalSpace (sp72)) :=
  propLogic29 _ _ _ Shared02.fact334 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1762 : ¬(CompletelyNormalSpace (sp59)) :=
  propLogic31 _ _ fact1761 («conditional_rule.open-extension-completely-normal» (X := (sp72)))
private theorem fact1763 : ¬(TopologyByExample.BiconnectedSpace (sp59)) :=
  propLogic123 _ _ _ _ fact884 fact1760 fact1762 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp59)) (h1 := h1) (h3 := h3))
private theorem fact1764 : ¬(TopologyByExample.BiconnectedSpace (sp33)) :=
  propLogic124 _ _ _ fact1758 fact1763 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp59)))
private theorem fact1765 : ¬(Subsingleton (sp33)) :=
  propLogic5 _ _ fact1764 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp33)))
private theorem fact1766 : ¬(T1Space (sp33)) :=
  propLogic81 _ _ _ _ fact1756 fact1757 fact1765 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp33)))
private theorem fact1767 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic18 _ _ fact888 («conditional_rule.closed-extension-well-filtered» (X := (sp59)))
private theorem fact1768 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic1 _ _ fact1767 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp33)))
private theorem fact1769 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp59)) :=
  have _h3755 : Nonempty (sp72) := condition883
  propLogic20 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp72)))
private theorem fact1770 : ¬(TopologyByExample.ArcConnectedSpace (sp33)) :=
  propLogic19 _ _ fact1769 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp59)))
private theorem fact1771 : ¬(T2Space (sp33)) :=
  propLogic25 _ _ _ fact1755 fact1770 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp33)))
private theorem fact1772 : TopologyByExample.DSpace (sp33) :=
  propLogic22 _ _ fact887 («conditional_rule.closed-extension-d-space» (X := (sp59)))
private theorem fact1773 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic18 _ _ fact889 («conditional_rule.closed-extension-sober» (X := (sp59)))
private theorem fact1774 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic19 _ _ fact890 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp59)))
private theorem fact1775 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic109 _ _ _ fact891 («conditional_rule.closed-extension-scott» (X := (sp59)))
private theorem fact1776 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic18 _ _ fact892 («conditional_rule.closed-extension-b-space» (X := (sp59)))
private theorem fact1777 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic18 _ _ fact893 («conditional_rule.closed-extension-c-space» (X := (sp59)))
private theorem fact1778 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic18 _ _ fact894 («conditional_rule.closed-extension-core-compact» (X := (sp59)))
private theorem fact1779 : CompactSpace (sp33) :=
  propLogic22 _ _ fact895 («conditional_rule.closed-extension-compact» (X := (sp59)))
private theorem fact1780 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic18 _ _ fact896 («conditional_rule.closed-extension-locally-compact» (X := (sp59)))
private theorem fact1781 : ¬(PrespectralSpace (sp33)) :=
  propLogic18 _ _ fact897 («conditional_rule.closed-extension-compact-open-basis» (X := (sp59)))
private theorem fact1782 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic22 _ _ fact898 («conditional_rule.closed-extension-coherent» (X := (sp59)))
private theorem fact1783 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic18 _ _ fact899 («conditional_rule.closed-extension-noetherian» (X := (sp59)))
private theorem fact1784 : ¬(SecondCountableTopology (sp33)) :=
  propLogic18 _ _ fact904 («conditional_rule.closed-extension-second-countable» (X := (sp59)))
private theorem fact1785 : ¬(IndiscreteTopology (sp33)) :=
  propLogic1 _ _ fact1784 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp33)))
private theorem fact1786 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic27 _ _ _ fact1756 fact1785 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp33)))
private theorem fact1787 : ¬(Finite (sp33)) :=
  propLogic18 _ _ fact901 («conditional_rule.closed-extension-finite» (X := (sp59)))
private theorem fact1788 : ¬(Countable (sp33)) :=
  propLogic18 _ _ fact902 («conditional_rule.closed-extension-countable» (X := (sp59)))
private theorem fact1789 : FirstCountableTopology (sp33) :=
  propLogic22 _ _ fact903 («conditional_rule.closed-extension-first-countable» (X := (sp59)))
private theorem fact1790 : BaireSpace (sp33) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp59)))
private theorem fact1791 : T0Space (sp33) :=
  propLogic22 _ _ fact906 («conditional_rule.closed-extension-t0» (X := (sp59)))
private theorem fact1792 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic31 _ _ fact1623 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1793 : Nonempty (sp66) := by
  have h3803 : Nonempty TopologyByExample.HalfDisc := condition477
  let : Nonempty TopologyByExample.HalfDisc := h3803
  have h3802 : Nonempty (sp66) := inferInstance
  exact h3802
private theorem fact1794 : ¬(T1Space (sp46)) :=
  have _h3804 : Nonempty (sp66) := condition1793
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact1795 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h3807 : Nonempty (sp66) := condition1793
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact1796 : ¬(T2Space (sp46)) :=
  have _h3810 : Nonempty (sp66) := condition1793
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact1797 : TopologyByExample.DSpace (sp46) :=
  propLogic33 _ _ fact1627 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact1798 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic33 _ _ fact1628 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact1799 : TopologyByExample.SoberSpace (sp46) :=
  propLogic33 _ _ fact1629 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact1800 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic31 _ _ fact1630 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact1801 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic31 _ _ fact1631 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact1802 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic31 _ _ fact1632 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact1803 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic31 _ _ fact1633 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact1804 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic31 _ _ fact1634 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact1805 : CompactSpace (sp46) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact1806 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic31 _ _ fact1636 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact1807 : ¬(PrespectralSpace (sp46)) :=
  propLogic31 _ _ fact1637 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact1808 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic33 _ _ fact1638 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact1809 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic31 _ _ fact1639 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact1810 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h3839 : Nonempty (sp66) := condition1793
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1811 : ¬(Finite (sp46)) :=
  propLogic31 _ _ fact1641 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact1812 : ¬(Countable (sp46)) :=
  propLogic31 _ _ fact1642 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact1813 : FirstCountableTopology (sp46) :=
  propLogic33 _ _ fact1643 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact1814 : ¬(SecondCountableTopology (sp46)) :=
  propLogic31 _ _ fact1644 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact1815 : BaireSpace (sp46) :=
  propLogic33 _ _ fact1645 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact1816 : T0Space (sp46) :=
  propLogic33 _ _ fact1646 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact1817 : TopologyByExample.TDSpace (sp70) :=
  propLogic33 _ _ fact397 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1818 : ¬(T1Space (sp70)) :=
  have _h3856 : Nonempty TopologyByExample.HalfDisc := condition477
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1819 : ¬(TopologyByExample.KCSpace (sp70)) :=
  have _h3859 : Nonempty TopologyByExample.HalfDisc := condition477
  propLogic20 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1820 : ¬(T2Space (sp70)) :=
  have _h3862 : Nonempty TopologyByExample.HalfDisc := condition477
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1821 : TopologyByExample.DSpace (sp70) :=
  propLogic33 _ _ fact468 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1822 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic33 _ _ fact1230 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1823 : TopologyByExample.SoberSpace (sp70) :=
  propLogic33 _ _ fact412 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1824 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic31 _ _ fact390 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact1825 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic31 _ _ fact398 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1826 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic31 _ _ fact406 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1827 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic31 _ _ fact410 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1828 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic31 _ _ fact413 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1829 : CompactSpace (sp70) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1830 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic31 _ _ fact409 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1831 : ¬(PrespectralSpace (sp70)) :=
  propLogic31 _ _ fact405 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1832 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic33 _ _ fact726 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1833 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic31 _ _ fact421 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1834 : ¬(ZeroDimensionalSpace (sp70)) :=
  have _h3891 : Nonempty TopologyByExample.HalfDisc := condition477
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1835 : ¬(Finite (sp70)) :=
  propLogic31 _ _ fact424 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1836 : ¬(Countable (sp70)) :=
  propLogic31 _ _ fact428 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1837 : FirstCountableTopology (sp70) :=
  propLogic33 _ _ fact430 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1838 : ¬(SecondCountableTopology (sp70)) :=
  propLogic31 _ _ fact435 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1839 : BaireSpace (sp70) :=
  propLogic33 _ _ fact1174 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1840 : T0Space (sp70) :=
  propLogic33 _ _ fact438 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1841 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic31 _ _ Shared01.fact1134 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1842 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := by
  have h3909 : Nonempty TopologyByExample.Helly.Space := condition669
  let : Nonempty TopologyByExample.Helly.Space := h3909
  have h3908 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := inferInstance
  exact h3908
private theorem fact1843 : ¬(T1Space (sp27)) :=
  have _h3910 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition1842
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1844 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h3913 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition1842
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1845 : ¬(T2Space (sp27)) :=
  have _h3916 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition1842
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1846 : TopologyByExample.DSpace (sp27) :=
  propLogic33 _ _ Shared01.fact1111 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1847 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic31 _ _ Shared01.fact1140 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1848 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic31 _ _ Shared01.fact1132 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1849 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic30 _ _ Shared01.fact1073 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1850 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic36 _ _ _ Shared01.fact1126 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1851 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic31 _ _ Shared01.fact1077 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1852 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic31 _ _ Shared01.fact1078 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1853 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic33 _ _ Shared01.fact1105 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1854 : CompactSpace (sp27) :=
  propLogic33 _ _ Shared01.fact1088 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1855 : LocallyCompactSpace (sp27) :=
  propLogic33 _ _ Shared01.fact1121 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1856 : ¬(PrespectralSpace (sp27)) :=
  propLogic31 _ _ Shared01.fact1096 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1857 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic33 _ _ Shared01.fact1084 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1858 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic31 _ _ Shared01.fact1124 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1859 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h3945 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition1842
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1860 : ¬(Finite (sp27)) :=
  propLogic31 _ _ Shared01.fact1114 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1861 : ¬(Countable (sp27)) :=
  propLogic31 _ _ Shared01.fact1106 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1862 : FirstCountableTopology (sp27) :=
  propLogic33 _ _ Shared01.fact1119 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1863 : ¬(SecondCountableTopology (sp27)) :=
  propLogic31 _ _ Shared01.fact1127 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1864 : BaireSpace (sp27) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1865 : T0Space (sp27) :=
  propLogic33 _ _ Shared01.fact1138 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1866 : TopologyByExample.TDSpace (sp55) :=
  propLogic33 _ _ fact907 («conditional_rule.closed-extension-t-d» (X := (sp71)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1867 : Nonempty (sp71) := by
  have h3963 : Nonempty TopologyByExample.Helly.Space := condition669
  let : Nonempty TopologyByExample.Helly.Space := h3963
  have h3962 : Nonempty (sp71) := inferInstance
  exact h3962
private theorem fact1868 : ¬(T1Space (sp55)) :=
  have _h3964 : Nonempty (sp71) := condition1867
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (sp71)))
private theorem fact1869 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h3967 : Nonempty (sp71) := condition1867
  propLogic20 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp71)))
private theorem fact1870 : ¬(T2Space (sp55)) :=
  have _h3970 : Nonempty (sp71) := condition1867
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (sp71)))
private theorem fact1871 : TopologyByExample.DSpace (sp55) :=
  propLogic33 _ _ fact911 («conditional_rule.closed-extension-d-space» (X := (sp71)))
private theorem fact1872 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic31 _ _ fact912 («conditional_rule.closed-extension-well-filtered» (X := (sp71)))
private theorem fact1873 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic31 _ _ fact913 («conditional_rule.closed-extension-sober» (X := (sp71)))
private theorem fact1874 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic30 _ _ fact914 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp71)))
private theorem fact1875 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic36 _ _ _ fact915 («conditional_rule.closed-extension-scott» (X := (sp71)))
private theorem fact1876 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic31 _ _ fact916 («conditional_rule.closed-extension-b-space» (X := (sp71)))
private theorem fact1877 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic31 _ _ fact917 («conditional_rule.closed-extension-c-space» (X := (sp71)))
private theorem fact1878 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic33 _ _ fact918 («conditional_rule.closed-extension-core-compact» (X := (sp71)))
private theorem fact1879 : CompactSpace (sp55) :=
  propLogic33 _ _ fact919 («conditional_rule.closed-extension-compact» (X := (sp71)))
private theorem fact1880 : LocallyCompactSpace (sp55) :=
  propLogic33 _ _ fact920 («conditional_rule.closed-extension-locally-compact» (X := (sp71)))
private theorem fact1881 : ¬(PrespectralSpace (sp55)) :=
  propLogic31 _ _ fact921 («conditional_rule.closed-extension-compact-open-basis» (X := (sp71)))
private theorem fact1882 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic33 _ _ fact922 («conditional_rule.closed-extension-coherent» (X := (sp71)))
private theorem fact1883 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic31 _ _ fact923 («conditional_rule.closed-extension-noetherian» (X := (sp71)))
private theorem fact1884 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h3999 : Nonempty (sp71) := condition1867
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact1885 : ¬(Finite (sp55)) :=
  propLogic31 _ _ fact925 («conditional_rule.closed-extension-finite» (X := (sp71)))
private theorem fact1886 : ¬(Countable (sp55)) :=
  propLogic31 _ _ fact926 («conditional_rule.closed-extension-countable» (X := (sp71)))
private theorem fact1887 : FirstCountableTopology (sp55) :=
  propLogic33 _ _ fact927 («conditional_rule.closed-extension-first-countable» (X := (sp71)))
private theorem fact1888 : ¬(SecondCountableTopology (sp55)) :=
  propLogic31 _ _ fact928 («conditional_rule.closed-extension-second-countable» (X := (sp71)))
private theorem fact1889 : BaireSpace (sp55) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp71)))
private theorem fact1890 : T0Space (sp55) :=
  propLogic33 _ _ fact930 («conditional_rule.closed-extension-t0» (X := (sp71)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1891 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h4016 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h4017 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h4016
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h4017
  have h4015 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h4016
    let h_nonempty := h4017
    exact (inferInstance))
  exact h4015
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1892 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h4019 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h4019
private theorem fact1893 : ¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4018 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1891
  have _h4020 : Nonempty TopologyByExample.TwoLimitSequence := condition1892
  propLogic28 _ _ _ Shared03.fact83 («conditional_rule.product-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1894 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := by
  have h4023 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1891
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h4023
  have h4024 : Nonempty TopologyByExample.TwoLimitSequence := condition1892
  let : Nonempty TopologyByExample.TwoLimitSequence := h4024
  have h4022 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := inferInstance
  exact h4022
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1895 : Nonempty TopologyByExample.Gao.Space := by
  have h4026 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h4026
private theorem fact1896 : ¬(TopologyByExample.TDSpace (sp36)) :=
  have _h4025 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4027 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic28 _ _ _ fact1893 («conditional_rule.product-t-d» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1897 : Countable TopologyByExample.Gao.Space := inferInstance
private theorem fact1898 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
private theorem fact1899 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic5 _ _ fact1898 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1900 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic27 _ _ _ fact1897 fact1899 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1901 : ¬(T1Space (sp36)) :=
  have _h4034 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4035 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic38 _ _ _ fact1900 («conditional_rule.product-t1» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1902 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact1903 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
private theorem fact1904 : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h4041 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic1 _ _ fact1903 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
private theorem fact1905 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Gao.Space) :=
  propLogic37 _ _ _ fact1902 fact1904 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.Gao.Space)))
private theorem fact1906 : ¬(TopologyByExample.KCSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1905 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact1907 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h4045 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4046 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic69 _ _ _ fact1906 («conditional_rule.product-kc-space-factors» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1908 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic6 _ _ fact1897 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1909 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic37 _ _ _ fact1908 fact1899 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1910 : ¬(T2Space (sp36)) :=
  have _h4053 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4054 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic38 _ _ _ fact1909 («conditional_rule.product-t2» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1911 : ¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4058 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1891
  have _h4059 : Nonempty TopologyByExample.TwoLimitSequence := condition1892
  propLogic28 _ _ _ Shared03.fact65 («conditional_rule.product-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1912 : ¬(TopologyByExample.DSpace (sp36)) :=
  have _h4061 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4062 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic28 _ _ _ fact1911 («conditional_rule.product-d-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1913 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  have _h4065 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4066 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic70 _ _ _ _ _ fact1905 («conditional_rule.product-well-filtered-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1914 : ¬(TopologyByExample.SoberSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1905 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact1915 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  have _h4071 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4072 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic38 _ _ _ fact1914 («conditional_rule.product-sober» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1916 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
private theorem fact1917 : ¬(AlexandrovDiscrete TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1916 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1918 : ¬(AlexandrovDiscrete (sp36)) :=
  have _h4077 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4078 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic38 _ _ _ fact1917 («conditional_rule.product-alexandrov» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1919 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4082 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1891
  have _h4083 : Nonempty TopologyByExample.TwoLimitSequence := condition1892
  propLogic70 _ _ _ _ _ Shared03.fact1245 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1920 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  have _h4085 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4086 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic47 _ _ _ _ _ fact1919 («conditional_rule.product-scott-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1921 : ¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4090 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1891
  have _h4091 : Nonempty TopologyByExample.TwoLimitSequence := condition1892
  propLogic28 _ _ _ Shared03.fact49 («conditional_rule.product-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1922 : ¬(TopologyByExample.BSpace (sp36)) :=
  have _h4093 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4094 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic28 _ _ _ fact1921 («conditional_rule.product-b-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1923 : ¬(TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4098 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1891
  have _h4099 : Nonempty TopologyByExample.TwoLimitSequence := condition1892
  propLogic38 _ _ _ Shared03.fact1219 («conditional_rule.product-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1924 : ¬(TopologyByExample.CSpace (sp36)) :=
  have _h4101 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4102 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic28 _ _ _ fact1923 («conditional_rule.product-c-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1925 : TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic13 _ _ _ Shared03.fact61 Shared03.fact1076 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1926 : TopologyByExample.CoreCompactSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact1902 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1927 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic13 _ _ _ fact1925 fact1926 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1928 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic5 _ _ fact1898 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1929 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1928 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1930 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1929 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1931 : ¬(CompactSpace (sp36)) :=
  have _h4117 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4118 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic38 _ _ _ fact1930 («conditional_rule.product-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1932 : LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic13 _ _ _ Shared03.fact60 Shared03.fact1075 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1933 : LocallyCompactSpace (sp36) :=
  propLogic13 _ _ _ fact1932 fact1902 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1934 : ¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4126 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1891
  have _h4127 : Nonempty TopologyByExample.TwoLimitSequence := condition1892
  propLogic28 _ _ _ Shared03.fact48 («conditional_rule.product-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1935 : ¬(PrespectralSpace (sp36)) :=
  have _h4129 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4130 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic28 _ _ _ fact1934 («conditional_rule.product-compact-open-basis» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1936 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4134 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1891
  have _h4135 : Nonempty TopologyByExample.TwoLimitSequence := condition1892
  propLogic42 _ _ _ _ _ Shared03.fact1069 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1937 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  have _h4137 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4138 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic80 _ _ _ _ _ fact1936 («conditional_rule.product-coherent-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1938 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Gao.Space) :=
  propLogic5 _ _ fact1930 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1939 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  have _h4143 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4144 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic38 _ _ _ fact1938 («conditional_rule.product-noetherian» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1940 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact1941 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic6 _ _ fact1940 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1942 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic27 _ _ _ fact1941 fact1916 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1943 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h4151 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4152 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic38 _ _ _ fact1942 («conditional_rule.product-zero-dimensional» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1944 : ¬(Finite TopologyByExample.Gao.Space) :=
  propLogic5 _ _ fact1917 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Gao.Space)))
private theorem fact1945 : ¬(Finite (sp36)) :=
  have _h4157 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4158 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic38 _ _ _ fact1944 («conditional_rule.product-finite» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1946 : Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic13 _ _ _ Shared03.fact63 Shared03.fact1080 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1947 : Countable (sp36) :=
  propLogic13 _ _ _ fact1946 fact1897 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1948 : FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic13 _ _ _ Shared03.fact72 Shared03.fact1238 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1949 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
private theorem fact1950 : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact1949 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
private theorem fact1951 : FirstCountableTopology (sp36) :=
  propLogic13 _ _ _ fact1948 fact1950 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1952 : SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic13 _ _ _ Shared03.fact71 Shared03.fact1078 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1953 : SecondCountableTopology (sp36) :=
  propLogic13 _ _ _ fact1952 fact1949 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1954 : ¬(BaireSpace (sp36)) :=
  have _h4175 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4176 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic73 _ _ _ _ _ _ _ fact1904 («conditional_rule.product-baire-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1955 : T0Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic13 _ _ _ Shared03.fact67 Shared03.fact1097 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1956 : T0Space TopologyByExample.Gao.Space := inferInstance
private theorem fact1957 : T0Space (sp36) :=
  propLogic13 _ _ _ fact1955 fact1956 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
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
theorem witness65 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (32817 : Nat).testBit i.val) :=
  Core.mk_realises 32817 (dec_true fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_true fact129) (dec_true fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32817 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact148, realises65⟩
-- 11101100000000010000000: sum(plane, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (32823 : Nat).testBit i.val) :=
  Core.mk_realises 32823 (dec_true fact149) (dec_true fact150) (dec_true fact151) (dec_false fact152) (dec_true fact153) (dec_true fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_true fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32823 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact172, realises67⟩
-- 00001100000010010000000: open-extension(sum(spec-reals, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact173, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (36912 : Nat).testBit i.val) :=
  Core.mk_realises 36912 (dec_false fact173) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_true fact178) (dec_true fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_true fact186) (dec_false fact187) (dec_false fact188) (dec_true fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact197, realises81⟩
-- 10001100000010010000000: open-extension(sum(plane, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact198, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (36913 : Nat).testBit i.val) :=
  Core.mk_realises 36913 (dec_true fact198) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_true fact205) (dec_true fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_true fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact224, realises82⟩
-- 00001100000000000001000: sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (524336 : Nat).testBit i.val) :=
  Core.mk_realises 524336 (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_true fact229) (dec_true fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact248, realises136⟩
-- 10001100000000000001000: sum(poset-two-zeros, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524337 : Nat).testBit i.val) :=
  Core.mk_realises 524337 (dec_true fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_true fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_true fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524337 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact272, realises137⟩
-- 11001100000000000001000: sum(two-limit-sequence, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524339 : Nat).testBit i.val) :=
  Core.mk_realises 524339 (dec_true fact273) (dec_true fact274) (dec_false fact275) (dec_false fact276) (dec_true fact277) (dec_true fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_true fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524339 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact296, realises138⟩
-- 00001100000010000001000: open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact297, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (528432 : Nat).testBit i.val) :=
  Core.mk_realises 528432 (dec_false fact297) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_true fact305) (dec_true fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact324, realises149⟩
-- 10001100000010000001000: open-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact325, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (528433 : Nat).testBit i.val) :=
  Core.mk_realises 528433 (dec_true fact325) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_true fact330) (dec_true fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_true fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_true fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact349, realises150⟩
-- 00001100000000010001000: sum(nat-top-scott, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared03.fact1211, fact350, fact351, fact352, Shared03.fact1194, Shared03.fact1214, Shared03.fact1210, Shared03.fact1164, Shared03.fact1206, Shared03.fact1168, Shared03.fact1180, Shared03.fact1191, Shared03.fact1186, Shared03.fact1201, Shared03.fact1188, Shared03.fact1185, Shared03.fact1203, fact353, Shared03.fact1196, Shared03.fact1192, Shared03.fact1200, Shared03.fact1208, Shared03.fact1179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557104 : Nat).testBit i.val) :=
  Core.mk_realises 557104 (dec_false Shared03.fact1211) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_true Shared03.fact1194) (dec_true Shared03.fact1214) (dec_false Shared03.fact1210) (dec_false Shared03.fact1164) (dec_false Shared03.fact1206) (dec_false Shared03.fact1168) (dec_false Shared03.fact1180) (dec_false Shared03.fact1191) (dec_false Shared03.fact1186) (dec_false Shared03.fact1201) (dec_false Shared03.fact1188) (dec_true Shared03.fact1185) (dec_false Shared03.fact1203) (dec_false fact353) (dec_false Shared03.fact1196) (dec_true Shared03.fact1192) (dec_false Shared03.fact1200) (dec_false Shared03.fact1208) (dec_false Shared03.fact1179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557104 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared03.fact1213, realises171⟩
-- 10001100000000010001000: sum(rationals, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (557105 : Nat).testBit i.val) :=
  Core.mk_realises 557105 (dec_true fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_true fact358) (dec_true fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_true fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_true fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557105 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact377, realises172⟩
-- 00000000000000000000100: sum(half-disc, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact391, fact399, fact407, fact411, fact414, fact417, fact418, fact419, fact420, fact422, fact423, fact425, fact429, fact431, fact436, fact437⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  Core.mk_realises 1048576 (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact391) (dec_false fact399) (dec_false fact407) (dec_false fact411) (dec_false fact414) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact422) (dec_false fact423) (dec_false fact425) (dec_false fact429) (dec_true fact431) (dec_false fact436) (dec_false fact437)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact439, realises211⟩
-- 10000000000000000000100: sum(half-disc, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  Core.mk_realises 1048577 (dec_true fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_true fact460) (dec_false fact461) (dec_false fact462)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact463, realises212⟩
-- 00001000000000000000100: sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (¬(TopologyByExample.TDSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact464, fact465, fact466, fact467, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact480, fact482, fact484, fact486, fact488, fact490, fact491, fact492, fact494, fact496, fact498, fact499⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  Core.mk_realises 1048592 (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_true fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact480) (dec_false fact482) (dec_false fact484) (dec_false fact486) (dec_false fact488) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact494) (dec_true fact496) (dec_false fact498) (dec_false fact499)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact501, realises213⟩
-- 10001000000000000000100: sum(half-disc, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  Core.mk_realises 1048593 (dec_true fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_true fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_true fact522) (dec_false fact523) (dec_false fact524)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact525, realises214⟩
-- 11001000000000000000100: sum(half-disc, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  Core.mk_realises 1048595 (dec_true fact526) (dec_true fact527) (dec_false fact528) (dec_false fact529) (dec_true fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_true fact546) (dec_false fact547) (dec_false fact548)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact549, realises215⟩
-- 00000000000010000000100: open-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness220 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact550, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises220 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  Core.mk_realises 1052672 (dec_false fact550) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_true fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_true fact571) (dec_false fact572) (dec_false fact573)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact574, realises220⟩
-- 10000000000010000000100: open-extension(sum(half-disc, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness221 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact575, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises221 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  Core.mk_realises 1052673 (dec_true fact575) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_true fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_true fact596) (dec_false fact597) (dec_false fact598)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact599, realises221⟩
-- 00001000000010000000100: open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness222 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact600, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises222 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  Core.mk_realises 1052688 (dec_false fact600) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_true fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_true fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_true fact622) (dec_false fact623) (dec_false fact624)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact625, realises222⟩
-- 10001000000010000000100: open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness223 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact626, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises223 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  Core.mk_realises 1052689 (dec_true fact626) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_true fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_true fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_true fact647) (dec_false fact648) (dec_false fact649)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact650, realises223⟩
-- 00001000000111000000100: sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness237 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact651, fact652, fact653, fact654, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact664, fact666, fact668, fact671, fact673, fact675, fact676, fact677, fact679, fact681, fact683, fact684⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises237 : Core.studyRow (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  Core.mk_realises 1062928 (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_true fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_true fact664) (dec_true fact666) (dec_true fact668) (dec_false fact671) (dec_false fact673) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact679) (dec_true fact681) (dec_false fact683) (dec_false fact684)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow237 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact686, realises237⟩
-- 11001000000111000000100: sum(helly-space, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness239 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises239 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  Core.mk_realises 1062931 (dec_true fact687) (dec_true fact688) (dec_false fact689) (dec_false fact690) (dec_true fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_true fact698) (dec_true fact699) (dec_true fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_false fact708) (dec_false fact709)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow239 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact710, realises239⟩
-- 00000000000000010000100: sum(half-disc, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness263 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises263 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  Core.mk_realises 1081344 (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_true fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_true fact732) (dec_false fact733) (dec_false fact734)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow263 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact735, realises263⟩
-- 10000000000000010000100: sum(half-disc, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness264 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises264 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  Core.mk_realises 1081345 (dec_true fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_true fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_true fact756) (dec_false fact757) (dec_false fact758)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow264 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact759, realises264⟩
-- 00001000000000010000100: sum(half-disc, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness265 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises265 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  Core.mk_realises 1081360 (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_true fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_true fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_true fact780) (dec_false fact781) (dec_false fact782)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow265 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact783, realises265⟩
-- 10001000000000010000100: sum(half-disc, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness266 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises266 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  Core.mk_realises 1081361 (dec_true fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_true fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_true fact804) (dec_false fact805) (dec_false fact806)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow266 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact807, realises266⟩
-- 11001000000000010000100: sum(half-disc, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness267 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises267 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  Core.mk_realises 1081363 (dec_true fact808) (dec_true fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_true fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_true fact828) (dec_false fact829) (dec_false fact830)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow267 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)), inferInstance, fact831, realises267⟩
-- 00000000000010010000100: open-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness272 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact832, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises272 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  Core.mk_realises 1085440 (dec_false fact832) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_true fact845) (dec_false fact846) (dec_false fact847) (dec_true fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_true fact853) (dec_false fact854) (dec_false fact855)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow272 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact856, realises272⟩
-- 00001000000010010000100: open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness274 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact857, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises274 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  Core.mk_realises 1085456 (dec_false fact857) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_true fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_true fact870) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_true fact878) (dec_false fact879) (dec_false fact880)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow274 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact881, realises274⟩
-- 10001000000010010000100: open-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness275 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact882, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises275 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  Core.mk_realises 1085457 (dec_true fact882) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_true fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_true fact895) (dec_false fact896) (dec_false fact897) (dec_true fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_true fact903) (dec_false fact904) (dec_false fact905)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow275 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact906, realises275⟩
-- 11001000000111010000100: sum(helly-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness291 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises291 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  Core.mk_realises 1095699 (dec_true fact907) (dec_true fact908) (dec_false fact909) (dec_false fact910) (dec_true fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_true fact918) (dec_true fact919) (dec_true fact920) (dec_false fact921) (dec_true fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_true fact927) (dec_false fact928) (dec_false fact929)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow291 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, fact930, realises291⟩
-- 10001110000101000000001: product(gillman-jerison-lambda, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness532 : (TopologyByExample.TDSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact934, fact937, fact938, fact939, fact941, fact944, fact946, fact949, fact951, fact954, fact955, fact958, fact962, fact963, fact969, fact970, fact972, fact973, fact976, fact979, fact980, fact981, fact985⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises532 : Core.studyRow ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  Core.mk_realises 4204657 (dec_true fact934) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_true fact941) (dec_true fact944) (dec_true fact946) (dec_false fact949) (dec_false fact951) (dec_false fact954) (dec_false fact955) (dec_true fact958) (dec_false fact962) (dec_true fact963) (dec_false fact969) (dec_false fact970) (dec_false fact972) (dec_false fact973) (dec_false fact976) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_true fact985)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow532 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact987, realises532⟩
-- 10001110000101010000001: closed-extension(gillman-jerison-lambda)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness615 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) := ⟨fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises615 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)) = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  Core.mk_realises 4237425 (dec_true fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_true fact992) (dec_true fact993) (dec_true fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_true fact999) (dec_false fact1000) (dec_true fact1001) (dec_false fact1002) (dec_true fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_true fact1011)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow615 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)), inferInstance, fact1012, realises615⟩
-- 11111110000101010000001: gillman-jerison-lambda
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness616 : (TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda) ∧ (T1Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda) ∧ (T2Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(CompactSpace TopologyByExample.GillmanJerisonLambda)) ∧ (LocallyCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Finite TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Countable TopologyByExample.GillmanJerisonLambda)) ∧ (¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (BaireSpace TopologyByExample.GillmanJerisonLambda) := ⟨fact933, fact932, fact942, fact931, fact940, fact943, fact945, fact948, fact950, fact953, fact952, fact957, fact961, fact956, fact968, fact1003, fact971, fact967, fact975, fact978, fact947, fact974, fact984⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises616 : Core.studyRow (TopologyByExample.GillmanJerisonLambda) = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  Core.mk_realises 4237439 (dec_true fact933) (dec_true fact932) (dec_true fact942) (dec_true fact931) (dec_true fact940) (dec_true fact943) (dec_true fact945) (dec_false fact948) (dec_false fact950) (dec_false fact953) (dec_false fact952) (dec_true fact957) (dec_false fact961) (dec_true fact956) (dec_false fact968) (dec_true fact1003) (dec_false fact971) (dec_false fact967) (dec_false fact975) (dec_false fact978) (dec_false fact947) (dec_false fact974) (dec_true fact984)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow616 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.GillmanJerisonLambda), inferInstance, fact986, realises616⟩
-- 00001100000000000001001: closed-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness677 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises677 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  Core.mk_realises 4718640 (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_true fact1017) (dec_true fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_true fact1032) (dec_false fact1033) (dec_false fact1034) (dec_true fact1035)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow677 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1036, realises677⟩
-- 10001100000000000001001: closed-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness678 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises678 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  Core.mk_realises 4718641 (dec_true fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_true fact1041) (dec_true fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_true fact1056) (dec_false fact1057) (dec_false fact1058) (dec_true fact1059)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow678 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1060, realises678⟩
-- 00001100000010000001001: closed-extension(open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness688 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1061, fact1062, fact1064, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1063, fact1080, fact1087, fact1088, fact1089, fact1085, fact1090, fact1091⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises688 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  Core.mk_realises 4722736 (dec_false fact1061) (dec_false fact1062) (dec_false fact1064) (dec_false fact1068) (dec_true fact1069) (dec_true fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_true fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1063) (dec_false fact1080) (dec_false fact1087) (dec_false fact1088) (dec_true fact1089) (dec_false fact1085) (dec_false fact1090) (dec_true fact1091)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow688 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1092, realises688⟩
-- 10001100000010000001001: closed-extension(open-extension(sum(poset-two-zeros, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness689 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1093, fact1102, fact1104, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1103, fact1120, fact1123, fact1124, fact1094, fact1100, fact1125, fact1126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises689 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  Core.mk_realises 4722737 (dec_true fact1093) (dec_false fact1102) (dec_false fact1104) (dec_false fact1108) (dec_true fact1109) (dec_true fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_true fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1103) (dec_false fact1120) (dec_false fact1123) (dec_false fact1124) (dec_true fact1094) (dec_false fact1100) (dec_false fact1125) (dec_true fact1126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow689 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1127, realises689⟩
-- 00000000000000000000101: closed-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness741 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises741 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  Core.mk_realises 5242880 (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_true fact1148) (dec_false fact1149) (dec_true fact1150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow741 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1151, realises741⟩
-- 10000000000000000000101: sum(half-disc, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness742 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises742 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  Core.mk_realises 5242881 (dec_true fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_true fact1172) (dec_false fact1173) (dec_true fact1175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow742 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1176, realises742⟩
-- 00001000000000000000101: closed-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness743 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises743 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  Core.mk_realises 5242896 (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_true fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_true fact1197) (dec_false fact1198) (dec_true fact1199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow743 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1200, realises743⟩
-- 10001000000000000000101: closed-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness744 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises744 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  Core.mk_realises 5242897 (dec_true fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_true fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_true fact1221) (dec_false fact1222) (dec_true fact1223)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow744 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1224, realises744⟩
-- 00001110000000000000101: sum(half-disc, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness745 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1225, fact1226, fact1227, fact1228, fact1229, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises745 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  Core.mk_realises 5242992 (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_true fact1229) (dec_true fact1231) (dec_true fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_true fact1246) (dec_false fact1247) (dec_true fact1248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow745 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1249, realises745⟩
-- 10001110000000000000101: product(half-disc, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness746 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises746 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  Core.mk_realises 5242993 (dec_true fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_true fact1254) (dec_true fact1255) (dec_true fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_true fact1270) (dec_false fact1271) (dec_true fact1272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow746 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1273, realises746⟩
-- 11001110000000000000101: product(half-disc, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness747 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1274, fact1275, fact1276, fact1277, fact469, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact479, fact481, fact483, fact485, fact487, fact489, fact1284, fact1285, fact493, fact495, fact497, fact1286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises747 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  Core.mk_realises 5242995 (dec_true fact1274) (dec_true fact1275) (dec_false fact1276) (dec_false fact1277) (dec_true fact469) (dec_true fact1278) (dec_true fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact479) (dec_false fact481) (dec_false fact483) (dec_false fact485) (dec_false fact487) (dec_false fact489) (dec_false fact1284) (dec_false fact1285) (dec_false fact493) (dec_true fact495) (dec_false fact497) (dec_true fact1286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow747 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact500, realises747⟩
-- 00000000000010000000101: closed-extension(open-extension(sum(half-disc, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness749 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1287, fact1289, fact1291, fact1295, fact1288, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1290, fact1306, fact1310, fact1311, fact1312, fact1313, fact1308, fact1314⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises749 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  Core.mk_realises 5246976 (dec_false fact1287) (dec_false fact1289) (dec_false fact1291) (dec_false fact1295) (dec_false fact1288) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_true fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1290) (dec_false fact1306) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_true fact1313) (dec_false fact1308) (dec_true fact1314)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow749 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1315, realises749⟩
-- 10000000000010000000101: open-extension(sum(half-disc, product(closed-ray-omega-one, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness750 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1316, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises750 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  Core.mk_realises 5246977 (dec_true fact1316) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_true fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_true fact1337) (dec_false fact1338) (dec_true fact1339)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow750 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1340, realises750⟩
-- 00001000000010000000101: closed-extension(open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness751 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1341, fact1342, fact1344, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1343, fact1360, fact1364, fact1365, fact1366, fact1367, fact1362, fact1368⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises751 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  Core.mk_realises 5246992 (dec_false fact1341) (dec_false fact1342) (dec_false fact1344) (dec_false fact1348) (dec_true fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_true fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1343) (dec_false fact1360) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_true fact1367) (dec_false fact1362) (dec_true fact1368)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow751 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1369, realises751⟩
-- 10001000000010000000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness752 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1370, fact1388, fact1390, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1389, fact1405, fact1408, fact1409, fact1410, fact1411, fact1406, fact1412⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises752 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  Core.mk_realises 5246993 (dec_true fact1370) (dec_false fact1388) (dec_false fact1390) (dec_false fact1393) (dec_true fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_true fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1389) (dec_false fact1405) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_true fact1411) (dec_false fact1406) (dec_true fact1412)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow752 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1413, realises752⟩
-- 00001110000010000000101: open-extension(sum(half-disc, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness753 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1414, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises753 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  Core.mk_realises 5247088 (dec_false fact1414) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_true fact1419) (dec_true fact1420) (dec_true fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_true fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_true fact1435) (dec_false fact1436) (dec_true fact1437)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow753 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1438, realises753⟩
-- 10001110000010000000101: open-extension(product(half-disc, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness754 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises754 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  Core.mk_realises 5247089 (dec_true fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_true fact1443) (dec_true fact1444) (dec_true fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_true fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_true fact1459) (dec_false fact1460) (dec_true fact1461)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow754 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1462, realises754⟩
-- 00001000000111000000101: closed-extension(sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness770 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1463, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises770 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  Core.mk_realises 5257232 (dec_false fact1463) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_true fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_true fact1476) (dec_true fact1477) (dec_true fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_true fact1485) (dec_false fact1486) (dec_true fact1487)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow770 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1488, realises770⟩
-- 10001000000111000000101: closed-extension(sum(helly-space, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness771 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1489, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises771 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  Core.mk_realises 5257233 (dec_true fact1489) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_true fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_true fact1501) (dec_true fact1502) (dec_true fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_true fact1510) (dec_false fact1511) (dec_true fact1512)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow771 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1513, realises771⟩
-- 11001110000111000000101: product(helly-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness774 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1514, fact1515, fact1516, fact1517, fact655, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact663, fact665, fact667, fact670, fact672, fact674, fact1524, fact1525, fact678, fact680, fact682, fact1526⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises774 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  Core.mk_realises 5257331 (dec_true fact1514) (dec_true fact1515) (dec_false fact1516) (dec_false fact1517) (dec_true fact655) (dec_true fact1518) (dec_true fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_true fact663) (dec_true fact665) (dec_true fact667) (dec_false fact670) (dec_false fact672) (dec_false fact674) (dec_false fact1524) (dec_false fact1525) (dec_false fact678) (dec_true fact680) (dec_false fact682) (dec_true fact1526)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow774 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact685, realises774⟩
-- 00000000000000010000101: closed-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness810 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises810 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  Core.mk_realises 5275648 (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_true fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_true fact1547) (dec_false fact1548) (dec_true fact1549)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow810 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1550, realises810⟩
-- 10000000000000010000101: sum(half-disc, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness811 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises811 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  Core.mk_realises 5275649 (dec_true fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_true fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_true fact1571) (dec_false fact1572) (dec_true fact1573)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow811 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1574, realises811⟩
-- 00001000000000010000101: closed-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness812 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises812 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  Core.mk_realises 5275664 (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_true fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_true fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_true fact1595) (dec_false fact1596) (dec_true fact1597)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow812 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1598, realises812⟩
-- 10001000000000010000101: closed-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness813 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises813 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  Core.mk_realises 5275665 (dec_true fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_true fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_true fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_true fact1619) (dec_false fact1620) (dec_true fact1621)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow813 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1622, realises813⟩
-- 00001110000000010000101: sum(half-disc, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness814 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises814 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  Core.mk_realises 5275760 (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_true fact1627) (dec_true fact1628) (dec_true fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_true fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_true fact1643) (dec_false fact1644) (dec_true fact1645)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow814 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1646, realises814⟩
-- 10001110000000010000101: closed-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness815 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) := ⟨fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises815 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  Core.mk_realises 5275761 (dec_true fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_true fact1651) (dec_true fact1652) (dec_true fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_true fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_true fact1667) (dec_false fact1668) (dec_true fact1669)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow815 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)), inferInstance, fact1670, realises815⟩
-- 11111110000000010000101: half-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness816 : (TopologyByExample.TDSpace TopologyByExample.HalfDisc) ∧ (T1Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.KCSpace TopologyByExample.HalfDisc) ∧ (T2Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.DSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.SoberSpace TopologyByExample.HalfDisc) ∧ (¬(AlexandrovDiscrete TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(CompactSpace TopologyByExample.HalfDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(PrespectralSpace TopologyByExample.HalfDisc)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HalfDisc) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HalfDisc)) ∧ (¬(Finite TopologyByExample.HalfDisc)) ∧ (¬(Countable TopologyByExample.HalfDisc)) ∧ (FirstCountableTopology TopologyByExample.HalfDisc) ∧ (¬(SecondCountableTopology TopologyByExample.HalfDisc)) ∧ (BaireSpace TopologyByExample.HalfDisc) := ⟨fact397, fact396, fact400, fact395, fact468, fact1230, fact412, fact390, fact398, fact406, fact410, fact413, fact416, fact409, fact405, fact726, fact421, fact404, fact424, fact428, fact430, fact435, fact1174⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises816 : Core.studyRow (TopologyByExample.HalfDisc) = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  Core.mk_realises 5275775 (dec_true fact397) (dec_true fact396) (dec_true fact400) (dec_true fact395) (dec_true fact468) (dec_true fact1230) (dec_true fact412) (dec_false fact390) (dec_false fact398) (dec_false fact406) (dec_false fact410) (dec_false fact413) (dec_false fact416) (dec_false fact409) (dec_false fact405) (dec_true fact726) (dec_false fact421) (dec_false fact404) (dec_false fact424) (dec_false fact428) (dec_true fact430) (dec_false fact435) (dec_true fact1174)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow816 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HalfDisc), inferInstance, fact438, realises816⟩
-- 00000000000010010000101: closed-extension(open-extension(sum(half-disc, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness818 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1671, fact1673, fact1675, fact1679, fact1672, fact1674, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1694, fact1695, fact1696, fact1697, fact1692, fact1698⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises818 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  Core.mk_realises 5279744 (dec_false fact1671) (dec_false fact1673) (dec_false fact1675) (dec_false fact1679) (dec_false fact1672) (dec_false fact1674) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_true fact1686) (dec_false fact1687) (dec_false fact1688) (dec_true fact1689) (dec_false fact1690) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_true fact1697) (dec_false fact1692) (dec_true fact1698)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow818 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1699, realises818⟩
-- 10000000000010010000101: open-extension(sum(half-disc, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness819 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1700, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises819 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  Core.mk_realises 5279745 (dec_true fact1700) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_true fact1713) (dec_false fact1714) (dec_false fact1715) (dec_true fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_true fact1721) (dec_false fact1722) (dec_true fact1723)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow819 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1724, realises819⟩
-- 00001000000010010000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness820 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1725, fact1726, fact1728, fact1732, fact1733, fact1727, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1748, fact1749, fact1750, fact1751, fact1746, fact1752⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises820 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  Core.mk_realises 5279760 (dec_false fact1725) (dec_false fact1726) (dec_false fact1728) (dec_false fact1732) (dec_true fact1733) (dec_false fact1727) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_false fact1738) (dec_false fact1739) (dec_true fact1740) (dec_false fact1741) (dec_false fact1742) (dec_true fact1743) (dec_false fact1744) (dec_false fact1748) (dec_false fact1749) (dec_false fact1750) (dec_true fact1751) (dec_false fact1746) (dec_true fact1752)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow820 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1753, realises820⟩
-- 10001000000010010000101: closed-extension(open-extension(sum(half-disc, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness821 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1754, fact1766, fact1768, fact1771, fact1772, fact1767, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1786, fact1787, fact1788, fact1789, fact1784, fact1790⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises821 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  Core.mk_realises 5279761 (dec_true fact1754) (dec_false fact1766) (dec_false fact1768) (dec_false fact1771) (dec_true fact1772) (dec_false fact1767) (dec_false fact1773) (dec_false fact1774) (dec_false fact1775) (dec_false fact1776) (dec_false fact1777) (dec_false fact1778) (dec_true fact1779) (dec_false fact1780) (dec_false fact1781) (dec_true fact1782) (dec_false fact1783) (dec_false fact1786) (dec_false fact1787) (dec_false fact1788) (dec_true fact1789) (dec_false fact1784) (dec_true fact1790)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow821 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1791, realises821⟩
-- 00001110000010010000101: open-extension(sum(half-disc, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness822 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1792, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814, fact1815⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises822 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  Core.mk_realises 5279856 (dec_false fact1792) (dec_false fact1794) (dec_false fact1795) (dec_false fact1796) (dec_true fact1797) (dec_true fact1798) (dec_true fact1799) (dec_false fact1800) (dec_false fact1801) (dec_false fact1802) (dec_false fact1803) (dec_false fact1804) (dec_true fact1805) (dec_false fact1806) (dec_false fact1807) (dec_true fact1808) (dec_false fact1809) (dec_false fact1810) (dec_false fact1811) (dec_false fact1812) (dec_true fact1813) (dec_false fact1814) (dec_true fact1815)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow822 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1816, realises822⟩
-- 10001110000010010000101: open-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness823 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) := ⟨fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834, fact1835, fact1836, fact1837, fact1838, fact1839⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises823 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  Core.mk_realises 5279857 (dec_true fact1817) (dec_false fact1818) (dec_false fact1819) (dec_false fact1820) (dec_true fact1821) (dec_true fact1822) (dec_true fact1823) (dec_false fact1824) (dec_false fact1825) (dec_false fact1826) (dec_false fact1827) (dec_false fact1828) (dec_true fact1829) (dec_false fact1830) (dec_false fact1831) (dec_true fact1832) (dec_false fact1833) (dec_false fact1834) (dec_false fact1835) (dec_false fact1836) (dec_true fact1837) (dec_false fact1838) (dec_true fact1839)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow823 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)), inferInstance, fact1840, realises823⟩
-- 00001000000111010000101: closed-extension(sum(helly-space, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness839 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1841, fact1843, fact1844, fact1845, fact1846, fact1847, fact1848, fact1849, fact1850, fact1851, fact1852, fact1853, fact1854, fact1855, fact1856, fact1857, fact1858, fact1859, fact1860, fact1861, fact1862, fact1863, fact1864⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises839 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  Core.mk_realises 5290000 (dec_false fact1841) (dec_false fact1843) (dec_false fact1844) (dec_false fact1845) (dec_true fact1846) (dec_false fact1847) (dec_false fact1848) (dec_false fact1849) (dec_false fact1850) (dec_false fact1851) (dec_false fact1852) (dec_true fact1853) (dec_true fact1854) (dec_true fact1855) (dec_false fact1856) (dec_true fact1857) (dec_false fact1858) (dec_false fact1859) (dec_false fact1860) (dec_false fact1861) (dec_true fact1862) (dec_false fact1863) (dec_true fact1864)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow839 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1865, realises839⟩
-- 10001000000111010000101: closed-extension(sum(helly-space, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness840 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1866, fact1868, fact1869, fact1870, fact1871, fact1872, fact1873, fact1874, fact1875, fact1876, fact1877, fact1878, fact1879, fact1880, fact1881, fact1882, fact1883, fact1884, fact1885, fact1886, fact1887, fact1888, fact1889⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises840 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  Core.mk_realises 5290001 (dec_true fact1866) (dec_false fact1868) (dec_false fact1869) (dec_false fact1870) (dec_true fact1871) (dec_false fact1872) (dec_false fact1873) (dec_false fact1874) (dec_false fact1875) (dec_false fact1876) (dec_false fact1877) (dec_true fact1878) (dec_true fact1879) (dec_true fact1880) (dec_false fact1881) (dec_true fact1882) (dec_false fact1883) (dec_false fact1884) (dec_false fact1885) (dec_false fact1886) (dec_true fact1887) (dec_false fact1888) (dec_true fact1889)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow840 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1890, realises840⟩
-- 11111110000111010000101: helly-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness843 : (TopologyByExample.TDSpace TopologyByExample.Helly.Space) ∧ (T1Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.Helly.Space) ∧ (T2Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.DSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.Helly.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space) ∧ (CompactSpace TopologyByExample.Helly.Space) ∧ (LocallyCompactSpace TopologyByExample.Helly.Space) ∧ (¬(PrespectralSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Helly.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Helly.Space)) ∧ (¬(Finite TopologyByExample.Helly.Space)) ∧ (¬(Countable TopologyByExample.Helly.Space)) ∧ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (¬(SecondCountableTopology TopologyByExample.Helly.Space)) ∧ (BaireSpace TopologyByExample.Helly.Space) := ⟨Shared02.fact359, Shared02.fact352, Shared02.fact367, Shared02.fact351, Shared02.fact378, Shared02.fact386, Shared02.fact382, Shared02.fact358, Shared02.fact384, Shared02.fact361, Shared02.fact360, Shared02.fact377, Shared02.fact362, Shared02.fact376, Shared02.fact375, Shared02.fact368, Shared02.fact383, Shared02.fact374, Shared02.fact380, Shared02.fact356, Shared02.fact381, Shared02.fact379, Shared02.fact366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises843 : Core.studyRow (TopologyByExample.Helly.Space) = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  Core.mk_realises 5290111 (dec_true Shared02.fact359) (dec_true Shared02.fact352) (dec_true Shared02.fact367) (dec_true Shared02.fact351) (dec_true Shared02.fact378) (dec_true Shared02.fact386) (dec_true Shared02.fact382) (dec_false Shared02.fact358) (dec_false Shared02.fact384) (dec_false Shared02.fact361) (dec_false Shared02.fact360) (dec_true Shared02.fact377) (dec_true Shared02.fact362) (dec_true Shared02.fact376) (dec_false Shared02.fact375) (dec_true Shared02.fact368) (dec_false Shared02.fact383) (dec_false Shared02.fact374) (dec_false Shared02.fact380) (dec_false Shared02.fact356) (dec_true Shared02.fact381) (dec_false Shared02.fact379) (dec_true Shared02.fact366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow843 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Helly.Space), inferInstance, Shared02.fact385, realises843⟩
-- 00000000000101000001110: product(product(right-order-rational-unit-interval, two-limit-sequence), gao-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1123 : (¬(TopologyByExample.TDSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T1Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T2Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(CompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (LocallyCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(PrespectralSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CoherentSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(Finite (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (Countable (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (FirstCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (SecondCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(BaireSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) := ⟨fact1896, fact1901, fact1907, fact1910, fact1912, fact1913, fact1915, fact1918, fact1920, fact1922, fact1924, fact1927, fact1931, fact1933, fact1935, fact1937, fact1939, fact1943, fact1945, fact1947, fact1951, fact1953, fact1954⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1123 : Core.studyRow (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  Core.mk_realises 3680256 (dec_false fact1896) (dec_false fact1901) (dec_false fact1907) (dec_false fact1910) (dec_false fact1912) (dec_false fact1913) (dec_false fact1915) (dec_false fact1918) (dec_false fact1920) (dec_false fact1922) (dec_false fact1924) (dec_true fact1927) (dec_false fact1931) (dec_true fact1933) (dec_false fact1935) (dec_false fact1937) (dec_false fact1939) (dec_false fact1943) (dec_false fact1945) (dec_true fact1947) (dec_true fact1951) (dec_true fact1953) (dec_false fact1954)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)), inferInstance, fact1957, realises1123⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
