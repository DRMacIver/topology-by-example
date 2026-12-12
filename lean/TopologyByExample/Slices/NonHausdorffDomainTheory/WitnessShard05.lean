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
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ConcentricCircles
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
public import TopologyByExample.Spaces.HeCompact
public import TopologyByExample.Spaces.HeDcpo
public import TopologyByExample.Spaces.HeOrder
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
Generated witness proof shard 05 for explicit study spaces.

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
private noncomputable abbrev sp13 := (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp15 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp16 := TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp17 := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp18 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp19 := ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp23 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp25 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp26 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp32 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp34 := (TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp36 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp38 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp39 := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)
private noncomputable abbrev sp40 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp41 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp42 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp43 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp44 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp45 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp46 := (ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp47 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp48 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp49 := (TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp50 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp51 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp52 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp53 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp54 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp55 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp56 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp57 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp58 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp59 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))
private noncomputable abbrev sp61 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp62 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp63 := (TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp64 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp65 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp66 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp67 := (TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp68 := (TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp69 := (TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp70 := (TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp71 := TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)
private noncomputable abbrev sp72 := (TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp73 := (ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp74 := TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp75 := (TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp76 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp77 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp78 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp79 := TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp80 := TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)
private noncomputable abbrev sp81 := TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp82 := TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)
private noncomputable abbrev sp83 := (TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp84 := (TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic27 _ _ _ Shared02.fact1347 («conditional_rule.sum-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact1 : ¬(T1Space (sp26)) :=
  propLogic27 _ _ _ Shared02.fact1349 («conditional_rule.sum-t1» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic27 _ _ _ Shared02.fact1345 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact3 : ¬(T2Space (sp26)) :=
  propLogic15 _ _ _ Shared02.fact740 («conditional_rule.sum-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact4 : TopologyByExample.DSpace (sp26) :=
  propLogic20 _ _ _ Shared02.fact729 Shared02.fact1342 («conditional_rule.sum-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic20 _ _ _ Shared02.fact727 Shared02.fact1352 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic15 _ _ _ Shared02.fact738 («conditional_rule.sum-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic15 _ _ _ Shared02.fact707 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic15 _ _ _ Shared02.fact736 («conditional_rule.sum-scott» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic15 _ _ _ Shared02.fact711 («conditional_rule.sum-b-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic15 _ _ _ Shared02.fact710 («conditional_rule.sum-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic15 _ _ _ Shared02.fact728 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact12 : ¬(CompactSpace (sp26)) :=
  propLogic15 _ _ _ Shared02.fact721 («conditional_rule.sum-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic15 _ _ _ Shared02.fact709 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp26)) :=
  propLogic15 _ _ _ Shared02.fact722 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic27 _ _ _ Shared02.fact1340 («conditional_rule.sum-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic15 _ _ _ Shared02.fact734 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic15 _ _ _ Shared02.fact742 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact18 : ¬(Finite (sp26)) :=
  propLogic15 _ _ _ Shared02.fact730 («conditional_rule.sum-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact19 : ¬(Countable (sp26)) :=
  propLogic27 _ _ _ Shared02.fact1341 («conditional_rule.sum-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp26)) :=
  propLogic15 _ _ _ Shared02.fact733 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp26)) :=
  propLogic15 _ _ _ Shared02.fact737 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact22 : ¬(BaireSpace (sp26)) :=
  propLogic15 _ _ _ Shared02.fact718 («conditional_rule.sum-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact23 : T0Space (sp26) :=
  propLogic20 _ _ _ Shared02.fact723 Shared02.fact1348 («conditional_rule.sum-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp59) :=
  propLogic81 _ _ _ Shared03.fact1251 Shared02.fact739 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact25 : T1Space (sp59) :=
  propLogic81 _ _ _ Shared03.fact393 Shared02.fact704 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic26 _ _ _ Shared00.fact1815 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact27 : ¬(T2Space (sp59)) :=
  propLogic28 _ _ _ Shared02.fact740 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact28 : TopologyByExample.DSpace (sp59) :=
  propLogic81 _ _ _ Shared03.fact394 Shared02.fact729 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact29 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic81 _ _ _ Shared02.fact1334 Shared02.fact727 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact738 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic28 _ _ _ Shared02.fact707 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact736 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact711 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact710 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact728 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact36 : ¬(CompactSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact721 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact37 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact709 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact38 : ¬(PrespectralSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact722 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  propLogic26 _ _ _ Shared03.fact372 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact734 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact742 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact42 : ¬(Finite (sp59)) :=
  propLogic28 _ _ _ Shared02.fact730 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact43 : ¬(Countable (sp59)) :=
  propLogic26 _ _ _ Shared03.fact390 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact44 : ¬(FirstCountableTopology (sp59)) :=
  propLogic28 _ _ _ Shared02.fact733 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact45 : ¬(SecondCountableTopology (sp59)) :=
  propLogic28 _ _ _ Shared02.fact737 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact46 : ¬(BaireSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact718 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact47 : T0Space (sp59) :=
  propLogic81 _ _ _ Shared03.fact428 Shared02.fact723 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact48 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic17 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition49 : Nonempty (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := by
  have h101 : Nonempty (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := by nonempty_of_literal (TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter)
  exact h101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition50 : Nonempty (sp26) := by
  have h102 : Nonempty (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := condition49
  let : Nonempty (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := h102
  have h100 : Nonempty (sp26) := inferInstance
  exact h100
private theorem fact51 : ¬(T1Space (sp10)) :=
  have _h103 : Nonempty (sp26) := condition50
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact52 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h106 : Nonempty (sp26) := condition50
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact53 : ¬(T2Space (sp10)) :=
  have _h109 : Nonempty (sp26) := condition50
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact54 : TopologyByExample.DSpace (sp10) :=
  propLogic21 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact55 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic21 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact56 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic17 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact57 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic17 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact58 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic17 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact59 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic17 _ _ fact9 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact60 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic17 _ _ fact10 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact61 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic17 _ _ fact11 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact62 : CompactSpace (sp10) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact63 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic17 _ _ fact13 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact64 : ¬(PrespectralSpace (sp10)) :=
  propLogic17 _ _ fact14 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact65 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic17 _ _ fact15 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact66 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic17 _ _ fact16 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact67 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h138 : Nonempty (sp26) := condition50
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact68 : ¬(Finite (sp10)) :=
  propLogic17 _ _ fact18 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact69 : ¬(Countable (sp10)) :=
  propLogic17 _ _ fact19 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact70 : ¬(FirstCountableTopology (sp10)) :=
  propLogic17 _ _ fact20 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact71 : ¬(SecondCountableTopology (sp10)) :=
  propLogic17 _ _ fact21 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact72 : ¬(BaireSpace (sp10)) :=
  propLogic17 _ _ fact22 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact73 : T0Space (sp10) :=
  propLogic21 _ _ fact23 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact74 : TopologyByExample.TDSpace (sp33) :=
  propLogic21 _ _ fact24 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition75 : Nonempty TopologyByExample.Telophase := by
  have h156 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition76 : Nonempty (sp59) := by
  have h157 : Nonempty TopologyByExample.Telophase := condition75
  let : Nonempty TopologyByExample.Telophase := h157
  have h155 : Nonempty (sp59) := inferInstance
  exact h155
private theorem fact77 : ¬(T1Space (sp33)) :=
  have _h158 : Nonempty (sp59) := condition76
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact78 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h161 : Nonempty (sp59) := condition76
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact79 : ¬(T2Space (sp33)) :=
  have _h164 : Nonempty (sp59) := condition76
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact80 : TopologyByExample.DSpace (sp33) :=
  propLogic21 _ _ fact28 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact81 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic21 _ _ fact29 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact82 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic17 _ _ fact30 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact83 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic17 _ _ fact31 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact84 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic17 _ _ fact32 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact85 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic17 _ _ fact33 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact86 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic17 _ _ fact34 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact87 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic17 _ _ fact35 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact88 : CompactSpace (sp33) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact89 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic17 _ _ fact37 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact90 : ¬(PrespectralSpace (sp33)) :=
  propLogic17 _ _ fact38 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact91 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic17 _ _ fact39 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact92 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic17 _ _ fact40 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact93 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h193 : Nonempty (sp59) := condition76
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact94 : ¬(Finite (sp33)) :=
  propLogic17 _ _ fact42 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact95 : ¬(Countable (sp33)) :=
  propLogic17 _ _ fact43 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact96 : ¬(FirstCountableTopology (sp33)) :=
  propLogic17 _ _ fact44 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact97 : ¬(SecondCountableTopology (sp33)) :=
  propLogic17 _ _ fact45 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact98 : ¬(BaireSpace (sp33)) :=
  propLogic17 _ _ fact46 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact99 : T0Space (sp33) :=
  propLogic21 _ _ fact47 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact100 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic26 _ _ _ Shared03.fact1088 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact101 : ¬(T1Space (sp56)) :=
  propLogic26 _ _ _ Shared03.fact1339 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact102 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic26 _ _ _ Shared03.fact1336 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact103 : ¬(T2Space (sp56)) :=
  propLogic28 _ _ _ Shared02.fact740 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact104 : TopologyByExample.DSpace (sp56) :=
  propLogic81 _ _ _ Shared03.fact1334 Shared02.fact729 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact105 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic81 _ _ _ Shared03.fact1065 Shared02.fact727 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact106 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic28 _ _ _ Shared02.fact738 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact107 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic28 _ _ _ Shared02.fact707 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact108 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic28 _ _ _ Shared02.fact736 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact109 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic28 _ _ _ Shared02.fact711 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact110 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic28 _ _ _ Shared02.fact710 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact111 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic28 _ _ _ Shared02.fact728 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact112 : ¬(CompactSpace (sp56)) :=
  propLogic28 _ _ _ Shared02.fact721 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact113 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic28 _ _ _ Shared02.fact709 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact114 : ¬(PrespectralSpace (sp56)) :=
  propLogic28 _ _ _ Shared02.fact722 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact115 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic81 _ _ _ Shared03.fact1331 Shared02.fact720 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact116 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic28 _ _ _ Shared02.fact734 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact117 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic28 _ _ _ Shared02.fact742 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact118 : ¬(Finite (sp56)) :=
  propLogic28 _ _ _ Shared02.fact730 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact119 : ¬(Countable (sp56)) :=
  propLogic26 _ _ _ Shared03.fact1332 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact120 : ¬(FirstCountableTopology (sp56)) :=
  propLogic28 _ _ _ Shared02.fact733 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact121 : ¬(SecondCountableTopology (sp56)) :=
  propLogic28 _ _ _ Shared02.fact737 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact122 : ¬(BaireSpace (sp56)) :=
  propLogic28 _ _ _ Shared02.fact718 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact123 : T0Space (sp56) :=
  propLogic81 _ _ _ Shared03.fact1090 Shared02.fact723 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact124 : TopologyByExample.TDSpace (sp40) :=
  propLogic64 _ _ _ Shared03.fact338 Shared02.fact829 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact125 : ¬(T1Space (sp40)) :=
  propLogic63 _ _ _ Shared02.fact831 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact126 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic63 _ _ _ Shared02.fact823 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact127 : ¬(T2Space (sp40)) :=
  propLogic63 _ _ _ Shared02.fact832 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact128 : TopologyByExample.DSpace (sp40) :=
  propLogic64 _ _ _ Shared03.fact304 Shared02.fact820 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact129 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic64 _ _ _ Shared03.fact993 Shared02.fact833 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact130 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic63 _ _ _ Shared02.fact828 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact131 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic63 _ _ _ Shared02.fact812 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact132 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic63 _ _ _ Shared02.fact826 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact133 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic63 _ _ _ Shared02.fact813 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact134 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic63 _ _ _ Shared02.fact815 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact135 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic63 _ _ _ Shared02.fact818 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact136 : ¬(CompactSpace (sp40)) :=
  propLogic61 _ _ _ Shared03.fact281 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact137 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic63 _ _ _ Shared02.fact824 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact138 : ¬(PrespectralSpace (sp40)) :=
  propLogic63 _ _ _ Shared02.fact817 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact139 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic64 _ _ _ Shared03.fact984 Shared02.fact816 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact140 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic63 _ _ _ Shared02.fact825 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact141 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic63 _ _ _ Shared02.fact834 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact142 : ¬(Finite (sp40)) :=
  propLogic63 _ _ _ Shared02.fact821 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact143 : ¬(Countable (sp40)) :=
  propLogic61 _ _ _ Shared03.fact300 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact144 : ¬(FirstCountableTopology (sp40)) :=
  propLogic63 _ _ _ Shared02.fact822 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact145 : ¬(SecondCountableTopology (sp40)) :=
  propLogic63 _ _ _ Shared02.fact827 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact146 : ¬(BaireSpace (sp40)) :=
  propLogic63 _ _ _ Shared02.fact814 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact147 : T0Space (sp40) :=
  propLogic64 _ _ _ Shared03.fact344 Shared02.fact830 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact148 : TopologyByExample.TDSpace (sp73) :=
  propLogic64 _ _ _ Shared03.fact338 Shared02.fact739 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact149 : T1Space (sp73) :=
  propLogic64 _ _ _ Shared03.fact992 Shared02.fact704 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact150 : TopologyByExample.KCSpace (sp73) :=
  propLogic64 _ _ _ Shared03.fact983 Shared02.fact719 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact151 : ¬(T2Space (sp73)) :=
  propLogic63 _ _ _ Shared02.fact740 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact152 : TopologyByExample.DSpace (sp73) :=
  propLogic64 _ _ _ Shared03.fact304 Shared02.fact729 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact153 : TopologyByExample.WellFilteredSpace (sp73) :=
  propLogic64 _ _ _ Shared03.fact993 Shared02.fact727 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact154 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  propLogic63 _ _ _ Shared02.fact738 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact155 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic63 _ _ _ Shared02.fact707 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact156 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  propLogic63 _ _ _ Shared02.fact736 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact157 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic63 _ _ _ Shared02.fact711 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact158 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic63 _ _ _ Shared02.fact710 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact159 : ¬(TopologyByExample.CoreCompactSpace (sp73)) :=
  propLogic63 _ _ _ Shared02.fact728 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact160 : ¬(CompactSpace (sp73)) :=
  propLogic63 _ _ _ Shared02.fact721 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact161 : ¬(LocallyCompactSpace (sp73)) :=
  propLogic63 _ _ _ Shared02.fact709 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact162 : ¬(PrespectralSpace (sp73)) :=
  propLogic63 _ _ _ Shared02.fact722 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact163 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic64 _ _ _ Shared03.fact984 Shared02.fact720 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact164 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic63 _ _ _ Shared02.fact734 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact165 : ¬(ZeroDimensionalSpace (sp73)) :=
  propLogic63 _ _ _ Shared02.fact742 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact166 : ¬(Finite (sp73)) :=
  propLogic63 _ _ _ Shared02.fact730 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact167 : ¬(Countable (sp73)) :=
  propLogic61 _ _ _ Shared03.fact300 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact168 : ¬(FirstCountableTopology (sp73)) :=
  propLogic63 _ _ _ Shared02.fact733 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact169 : ¬(SecondCountableTopology (sp73)) :=
  propLogic63 _ _ _ Shared02.fact737 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact170 : ¬(BaireSpace (sp73)) :=
  propLogic63 _ _ _ Shared02.fact718 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact171 : T0Space (sp73) :=
  propLogic64 _ _ _ Shared03.fact344 Shared02.fact723 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact172 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic17 _ _ fact100 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition173 : Nonempty TopologyByExample.SpecRealSpace := by
  have h355 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition174 : Nonempty (sp56) := by
  have h356 : Nonempty TopologyByExample.SpecRealSpace := condition173
  let : Nonempty TopologyByExample.SpecRealSpace := h356
  have h354 : Nonempty (sp56) := inferInstance
  exact h354
private theorem fact175 : ¬(T1Space (sp29)) :=
  have _h357 : Nonempty (sp56) := condition174
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact176 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h360 : Nonempty (sp56) := condition174
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact177 : ¬(T2Space (sp29)) :=
  have _h363 : Nonempty (sp56) := condition174
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact178 : TopologyByExample.DSpace (sp29) :=
  propLogic21 _ _ fact104 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact179 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic21 _ _ fact105 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact180 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic17 _ _ fact106 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact181 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic17 _ _ fact107 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact182 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic17 _ _ fact108 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact183 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic17 _ _ fact109 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact184 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic17 _ _ fact110 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact185 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic17 _ _ fact111 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact186 : CompactSpace (sp29) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact187 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic17 _ _ fact113 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact188 : ¬(PrespectralSpace (sp29)) :=
  propLogic17 _ _ fact114 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact189 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic21 _ _ fact115 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact190 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic17 _ _ fact116 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact191 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h392 : Nonempty (sp56) := condition174
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact192 : ¬(Finite (sp29)) :=
  propLogic17 _ _ fact118 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact193 : ¬(Countable (sp29)) :=
  propLogic17 _ _ fact119 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact194 : ¬(FirstCountableTopology (sp29)) :=
  propLogic17 _ _ fact120 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact195 : ¬(SecondCountableTopology (sp29)) :=
  propLogic17 _ _ fact121 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact196 : ¬(BaireSpace (sp29)) :=
  propLogic17 _ _ fact122 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact197 : T0Space (sp29) :=
  propLogic21 _ _ fact123 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact198 : TopologyByExample.TDSpace (sp43) :=
  propLogic21 _ _ fact148 («conditional_rule.open-extension-t-d» (X := (sp73)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition199 : Nonempty ℝ := by
  have h411 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition200 : Nonempty (ℝ × ℝ) := by
  have h412 : Nonempty ℝ := condition199
  let : Nonempty ℝ := h412
  have h413 : Nonempty ℝ := condition199
  let : Nonempty ℝ := h413
  have h410 : Nonempty (ℝ × ℝ) := inferInstance
  exact h410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition201 : Nonempty (sp73) := by
  have h414 : Nonempty (ℝ × ℝ) := condition200
  let : Nonempty (ℝ × ℝ) := h414
  have h409 : Nonempty (sp73) := inferInstance
  exact h409
private theorem fact202 : ¬(T1Space (sp43)) :=
  have _h415 : Nonempty (sp73) := condition201
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp73)))
private theorem fact203 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h418 : Nonempty (sp73) := condition201
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp73)))
private theorem fact204 : ¬(T2Space (sp43)) :=
  have _h421 : Nonempty (sp73) := condition201
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp73)))
private theorem fact205 : TopologyByExample.DSpace (sp43) :=
  propLogic21 _ _ fact152 («conditional_rule.open-extension-d-space» (X := (sp73)))
private theorem fact206 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic21 _ _ fact153 («conditional_rule.open-extension-well-filtered» (X := (sp73)))
private theorem fact207 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic17 _ _ fact154 («conditional_rule.open-extension-sober» (X := (sp73)))
private theorem fact208 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic17 _ _ fact155 («conditional_rule.open-extension-alexandrov» (X := (sp73)))
private theorem fact209 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic17 _ _ fact156 («conditional_rule.open-extension-scott» (X := (sp73)))
private theorem fact210 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic17 _ _ fact157 («conditional_rule.open-extension-b-space» (X := (sp73)))
private theorem fact211 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic17 _ _ fact158 («conditional_rule.open-extension-c-space» (X := (sp73)))
private theorem fact212 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic17 _ _ fact159 («conditional_rule.open-extension-core-compact» (X := (sp73)))
private theorem fact213 : CompactSpace (sp43) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp73)))
private theorem fact214 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic17 _ _ fact161 («conditional_rule.open-extension-locally-compact» (X := (sp73)))
private theorem fact215 : ¬(PrespectralSpace (sp43)) :=
  propLogic17 _ _ fact162 («conditional_rule.open-extension-compact-open-basis» (X := (sp73)))
private theorem fact216 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic21 _ _ fact163 («conditional_rule.open-extension-coherent» (X := (sp73)))
private theorem fact217 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic17 _ _ fact164 («conditional_rule.open-extension-noetherian» (X := (sp73)))
private theorem fact218 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h450 : Nonempty (sp73) := condition201
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact219 : ¬(Finite (sp43)) :=
  propLogic17 _ _ fact166 («conditional_rule.open-extension-finite» (X := (sp73)))
private theorem fact220 : ¬(Countable (sp43)) :=
  propLogic17 _ _ fact167 («conditional_rule.open-extension-countable» (X := (sp73)))
private theorem fact221 : ¬(FirstCountableTopology (sp43)) :=
  propLogic17 _ _ fact168 («conditional_rule.open-extension-first-countable» (X := (sp73)))
private theorem fact222 : ¬(SecondCountableTopology (sp43)) :=
  propLogic17 _ _ fact169 («conditional_rule.open-extension-second-countable» (X := (sp73)))
private theorem fact223 : ¬(BaireSpace (sp43)) :=
  propLogic17 _ _ fact170 («conditional_rule.open-extension-baire» (X := (sp73)))
private theorem fact224 : T0Space (sp43) :=
  propLogic21 _ _ fact171 («conditional_rule.open-extension-t0» (X := (sp73)))
private theorem fact225 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic27 _ _ _ Shared03.fact1764 («conditional_rule.sum-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact226 : ¬(T1Space (sp18)) :=
  propLogic27 _ _ _ Shared01.fact1377 («conditional_rule.sum-t1» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact227 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic27 _ _ _ Shared01.fact1371 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact228 : ¬(T2Space (sp18)) :=
  propLogic15 _ _ _ Shared02.fact740 («conditional_rule.sum-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact229 : TopologyByExample.DSpace (sp18) :=
  propLogic20 _ _ _ Shared02.fact729 Shared01.fact1367 («conditional_rule.sum-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact230 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic20 _ _ _ Shared02.fact727 Shared01.fact1380 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact231 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic15 _ _ _ Shared02.fact738 («conditional_rule.sum-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact232 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic15 _ _ _ Shared02.fact707 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact233 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic15 _ _ _ Shared02.fact736 («conditional_rule.sum-scott» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact234 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic15 _ _ _ Shared02.fact711 («conditional_rule.sum-b-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact235 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic15 _ _ _ Shared02.fact710 («conditional_rule.sum-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact236 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic15 _ _ _ Shared02.fact728 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact237 : ¬(CompactSpace (sp18)) :=
  propLogic15 _ _ _ Shared02.fact721 («conditional_rule.sum-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact238 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic15 _ _ _ Shared02.fact709 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact239 : ¬(PrespectralSpace (sp18)) :=
  propLogic15 _ _ _ Shared02.fact722 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact240 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic27 _ _ _ Shared03.fact1743 («conditional_rule.sum-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact241 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic15 _ _ _ Shared02.fact734 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact242 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic15 _ _ _ Shared02.fact742 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact243 : ¬(Finite (sp18)) :=
  propLogic15 _ _ _ Shared02.fact730 («conditional_rule.sum-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact244 : Countable (sp18) :=
  propLogic20 _ _ _ Shared02.fact713 Shared03.fact1750 («conditional_rule.sum-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact245 : ¬(FirstCountableTopology (sp18)) :=
  propLogic15 _ _ _ Shared02.fact733 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact246 : ¬(SecondCountableTopology (sp18)) :=
  propLogic15 _ _ _ Shared02.fact737 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact247 : ¬(BaireSpace (sp18)) :=
  propLogic15 _ _ _ Shared02.fact718 («conditional_rule.sum-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact248 : T0Space (sp18) :=
  propLogic20 _ _ _ Shared02.fact723 Shared03.fact1766 («conditional_rule.sum-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact249 : TopologyByExample.TDSpace (sp55) :=
  propLogic81 _ _ _ Shared03.fact1704 Shared02.fact739 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact250 : ¬(T1Space (sp55)) :=
  propLogic26 _ _ _ Shared03.fact1713 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact251 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic26 _ _ _ Shared02.fact1267 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact252 : ¬(T2Space (sp55)) :=
  propLogic28 _ _ _ Shared02.fact740 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact253 : TopologyByExample.DSpace (sp55) :=
  propLogic81 _ _ _ Shared03.fact947 Shared02.fact729 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact254 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic81 _ _ _ Shared02.fact1256 Shared02.fact727 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact255 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic28 _ _ _ Shared02.fact738 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact256 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic28 _ _ _ Shared02.fact707 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact257 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic28 _ _ _ Shared02.fact736 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact258 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic28 _ _ _ Shared02.fact711 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact259 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic28 _ _ _ Shared02.fact710 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact260 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic28 _ _ _ Shared02.fact728 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact261 : ¬(CompactSpace (sp55)) :=
  propLogic28 _ _ _ Shared02.fact721 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact262 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic28 _ _ _ Shared02.fact709 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact263 : ¬(PrespectralSpace (sp55)) :=
  propLogic28 _ _ _ Shared02.fact722 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact264 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic26 _ _ _ Shared03.fact929 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact265 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic28 _ _ _ Shared02.fact734 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact266 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic28 _ _ _ Shared02.fact742 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact267 : ¬(Finite (sp55)) :=
  propLogic28 _ _ _ Shared02.fact730 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact268 : Countable (sp55) :=
  propLogic81 _ _ _ Shared03.fact952 Shared02.fact713 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact269 : ¬(FirstCountableTopology (sp55)) :=
  propLogic28 _ _ _ Shared02.fact733 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact270 : ¬(SecondCountableTopology (sp55)) :=
  propLogic28 _ _ _ Shared02.fact737 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact271 : ¬(BaireSpace (sp55)) :=
  propLogic28 _ _ _ Shared02.fact718 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact272 : T0Space (sp55) :=
  propLogic81 _ _ _ Shared03.fact963 Shared02.fact723 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact273 : TopologyByExample.TDSpace (sp49) :=
  propLogic81 _ _ _ Shared02.fact187 Shared02.fact739 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact274 : T1Space (sp49) :=
  propLogic81 _ _ _ Shared03.fact1406 Shared02.fact704 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact275 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic26 _ _ _ Shared02.fact1794 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact276 : ¬(T2Space (sp49)) :=
  propLogic28 _ _ _ Shared02.fact740 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact277 : TopologyByExample.DSpace (sp49) :=
  propLogic81 _ _ _ Shared02.fact1789 Shared02.fact729 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact278 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic81 _ _ _ Shared02.fact1808 Shared02.fact727 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact279 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact738 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact280 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic28 _ _ _ Shared02.fact707 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact281 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact736 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact282 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact711 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact283 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact710 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact284 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact728 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact285 : ¬(CompactSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact721 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact286 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact709 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact287 : ¬(PrespectralSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact722 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact288 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic26 _ _ _ Shared02.fact195 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact289 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact734 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact290 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact742 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact291 : ¬(Finite (sp49)) :=
  propLogic28 _ _ _ Shared02.fact730 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact292 : Countable (sp49) :=
  propLogic81 _ _ _ Shared03.fact1388 Shared02.fact713 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact293 : ¬(FirstCountableTopology (sp49)) :=
  propLogic28 _ _ _ Shared02.fact733 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact294 : ¬(SecondCountableTopology (sp49)) :=
  propLogic28 _ _ _ Shared02.fact737 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact295 : ¬(BaireSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact718 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact296 : T0Space (sp49) :=
  propLogic81 _ _ _ Shared03.fact1407 Shared02.fact723 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact297 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic17 _ _ fact225 («conditional_rule.open-extension-t-d» (X := (sp18)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition298 : Nonempty (sp18) := by
  have h612 : Nonempty (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := condition49
  let : Nonempty (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := h612
  have h611 : Nonempty (sp18) := inferInstance
  exact h611
private theorem fact299 : ¬(T1Space (sp6)) :=
  have _h613 : Nonempty (sp18) := condition298
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp18)))
private theorem fact300 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h616 : Nonempty (sp18) := condition298
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp18)))
private theorem fact301 : ¬(T2Space (sp6)) :=
  have _h619 : Nonempty (sp18) := condition298
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp18)))
private theorem fact302 : TopologyByExample.DSpace (sp6) :=
  propLogic21 _ _ fact229 («conditional_rule.open-extension-d-space» (X := (sp18)))
private theorem fact303 : TopologyByExample.WellFilteredSpace (sp6) :=
  propLogic21 _ _ fact230 («conditional_rule.open-extension-well-filtered» (X := (sp18)))
private theorem fact304 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic17 _ _ fact231 («conditional_rule.open-extension-sober» (X := (sp18)))
private theorem fact305 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic17 _ _ fact232 («conditional_rule.open-extension-alexandrov» (X := (sp18)))
private theorem fact306 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic17 _ _ fact233 («conditional_rule.open-extension-scott» (X := (sp18)))
private theorem fact307 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic17 _ _ fact234 («conditional_rule.open-extension-b-space» (X := (sp18)))
private theorem fact308 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic17 _ _ fact235 («conditional_rule.open-extension-c-space» (X := (sp18)))
private theorem fact309 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic17 _ _ fact236 («conditional_rule.open-extension-core-compact» (X := (sp18)))
private theorem fact310 : CompactSpace (sp6) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp18)))
private theorem fact311 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic17 _ _ fact238 («conditional_rule.open-extension-locally-compact» (X := (sp18)))
private theorem fact312 : ¬(PrespectralSpace (sp6)) :=
  propLogic17 _ _ fact239 («conditional_rule.open-extension-compact-open-basis» (X := (sp18)))
private theorem fact313 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic17 _ _ fact240 («conditional_rule.open-extension-coherent» (X := (sp18)))
private theorem fact314 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic17 _ _ fact241 («conditional_rule.open-extension-noetherian» (X := (sp18)))
private theorem fact315 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h648 : Nonempty (sp18) := condition298
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact316 : ¬(Finite (sp6)) :=
  propLogic17 _ _ fact243 («conditional_rule.open-extension-finite» (X := (sp18)))
private theorem fact317 : Countable (sp6) :=
  propLogic21 _ _ fact244 («conditional_rule.open-extension-countable» (X := (sp18)))
private theorem fact318 : ¬(FirstCountableTopology (sp6)) :=
  propLogic17 _ _ fact245 («conditional_rule.open-extension-first-countable» (X := (sp18)))
private theorem fact319 : ¬(SecondCountableTopology (sp6)) :=
  propLogic17 _ _ fact246 («conditional_rule.open-extension-second-countable» (X := (sp18)))
private theorem fact320 : ¬(BaireSpace (sp6)) :=
  propLogic17 _ _ fact247 («conditional_rule.open-extension-baire» (X := (sp18)))
private theorem fact321 : T0Space (sp6) :=
  propLogic21 _ _ fact248 («conditional_rule.open-extension-t0» (X := (sp18)))
private theorem fact322 : TopologyByExample.TDSpace (sp28) :=
  propLogic21 _ _ fact249 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition323 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h666 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h666
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition324 : Nonempty (sp55) := by
  have h667 : Nonempty TopologyByExample.PosetTwoZeros := condition323
  let : Nonempty TopologyByExample.PosetTwoZeros := h667
  have h665 : Nonempty (sp55) := inferInstance
  exact h665
private theorem fact325 : ¬(T1Space (sp28)) :=
  have _h668 : Nonempty (sp55) := condition324
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact326 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h671 : Nonempty (sp55) := condition324
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact327 : ¬(T2Space (sp28)) :=
  have _h674 : Nonempty (sp55) := condition324
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact328 : TopologyByExample.DSpace (sp28) :=
  propLogic21 _ _ fact253 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact329 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic21 _ _ fact254 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact330 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic17 _ _ fact255 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact331 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic17 _ _ fact256 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact332 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic17 _ _ fact257 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact333 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic17 _ _ fact258 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact334 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic17 _ _ fact259 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact335 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic17 _ _ fact260 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact336 : CompactSpace (sp28) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact337 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic17 _ _ fact262 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact338 : ¬(PrespectralSpace (sp28)) :=
  propLogic17 _ _ fact263 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact339 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic17 _ _ fact264 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact340 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic17 _ _ fact265 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact341 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h703 : Nonempty (sp55) := condition324
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact342 : ¬(Finite (sp28)) :=
  propLogic17 _ _ fact267 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact343 : Countable (sp28) :=
  propLogic21 _ _ fact268 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact344 : ¬(FirstCountableTopology (sp28)) :=
  propLogic17 _ _ fact269 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact345 : ¬(SecondCountableTopology (sp28)) :=
  propLogic17 _ _ fact270 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact346 : ¬(BaireSpace (sp28)) :=
  propLogic17 _ _ fact271 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact347 : T0Space (sp28) :=
  propLogic21 _ _ fact272 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact348 : ¬(T1Space (sp48)) :=
  propLogic26 _ _ _ Shared03.fact1505 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact349 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic26 _ _ _ Shared03.fact1496 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact350 : ¬(T2Space (sp48)) :=
  propLogic28 _ _ _ Shared02.fact740 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact351 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic28 _ _ _ Shared02.fact742 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact352 : ¬(BaireSpace (sp48)) :=
  propLogic28 _ _ _ Shared02.fact718 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact353 : TopologyByExample.TDSpace (sp46) :=
  propLogic64 _ _ _ Shared03.fact1314 Shared02.fact829 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact354 : ¬(T1Space (sp46)) :=
  propLogic63 _ _ _ Shared02.fact831 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact355 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic63 _ _ _ Shared02.fact823 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact356 : ¬(T2Space (sp46)) :=
  propLogic63 _ _ _ Shared02.fact832 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact357 : TopologyByExample.DSpace (sp46) :=
  propLogic64 _ _ _ Shared03.fact1310 Shared02.fact820 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact358 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic64 _ _ _ Shared03.fact1315 Shared02.fact833 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact359 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic63 _ _ _ Shared02.fact828 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact360 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic63 _ _ _ Shared02.fact812 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact361 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic63 _ _ _ Shared02.fact826 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact362 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic63 _ _ _ Shared02.fact813 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact363 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic63 _ _ _ Shared02.fact815 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact364 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic63 _ _ _ Shared02.fact818 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact365 : ¬(CompactSpace (sp46)) :=
  propLogic61 _ _ _ Shared03.fact1306 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact366 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic63 _ _ _ Shared02.fact824 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact367 : ¬(PrespectralSpace (sp46)) :=
  propLogic63 _ _ _ Shared02.fact817 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact368 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic64 _ _ _ Shared03.fact1305 Shared02.fact816 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact369 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic63 _ _ _ Shared02.fact825 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact370 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic63 _ _ _ Shared02.fact834 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact371 : ¬(Finite (sp46)) :=
  propLogic63 _ _ _ Shared02.fact821 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact372 : Countable (sp46) :=
  propLogic64 _ _ _ Shared03.fact107 Shared02.fact819 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact373 : ¬(FirstCountableTopology (sp46)) :=
  propLogic63 _ _ _ Shared02.fact822 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact374 : ¬(SecondCountableTopology (sp46)) :=
  propLogic63 _ _ _ Shared02.fact827 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact375 : ¬(BaireSpace (sp46)) :=
  propLogic63 _ _ _ Shared02.fact814 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact376 : T0Space (sp46) :=
  propLogic64 _ _ _ Shared03.fact1193 Shared02.fact830 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition377 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h777 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h777
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition378 : Nonempty (sp48) := by
  have h778 : Nonempty TopologyByExample.NatTopScottSpace := condition377
  let : Nonempty TopologyByExample.NatTopScottSpace := h778
  have h776 : Nonempty (sp48) := inferInstance
  exact h776
private theorem fact379 : ¬(T1Space (sp23)) :=
  have _h779 : Nonempty (sp48) := condition378
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp48)))
private theorem fact380 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h782 : Nonempty (sp48) := condition378
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp48)))
private theorem fact381 : ¬(T2Space (sp23)) :=
  have _h785 : Nonempty (sp48) := condition378
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp48)))
private theorem fact382 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h788 : Nonempty (sp48) := condition378
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact383 : ¬(BaireSpace (sp23)) :=
  propLogic17 _ _ fact352 («conditional_rule.open-extension-baire» (X := (sp48)))
private theorem fact384 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic63 _ _ _ Shared01.fact1405 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact385 : ¬(T1Space (sp38)) :=
  propLogic63 _ _ _ Shared01.fact1410 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact386 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic63 _ _ _ Shared01.fact1399 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact387 : ¬(T2Space (sp38)) :=
  propLogic63 _ _ _ Shared01.fact1412 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact388 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic63 _ _ _ Shared01.fact1392 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact389 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic63 _ _ _ Shared01.fact1413 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact390 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic63 _ _ _ Shared01.fact1403 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact391 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace
private theorem fact392 : PreconnectedSpace TopologyByExample.HalfDisc :=
  propLogic6 _ _ fact391 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact393 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
private theorem fact394 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact393 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact395 : ¬(TopologyByExample.PSpace TopologyByExample.HalfDisc) :=
  propLogic59 _ _ _ fact392 fact394 (fun _ _ ↦ «conditional_rule.p-space-connected-strongly-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact396 : ¬(AlexandrovDiscrete TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact395 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact397 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic61 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact398 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
private theorem fact399 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic6 _ _ fact398 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
private theorem fact400 : T25Space TopologyByExample.HalfDisc :=
  propLogic10 _ _ fact399 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
private theorem fact401 : T2Space TopologyByExample.HalfDisc :=
  propLogic6 _ _ fact400 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact402 : T1Space TopologyByExample.HalfDisc :=
  propLogic6 _ _ fact401 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact403 : TopologyByExample.TDSpace TopologyByExample.HalfDisc :=
  propLogic6 _ _ fact402 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact404 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc) :=
  propLogic18 _ _ _ fact403 fact396 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact405 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic61 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact406 : TopologyByExample.KCSpace TopologyByExample.HalfDisc :=
  propLogic6 _ _ fact401 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.HalfDisc)))
private theorem fact407 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace
private theorem fact408 : ¬(RegularSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact407 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HalfDisc)))
private theorem fact409 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact408 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact410 : ¬(ZeroDimensionalSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact409 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact411 : ¬(PrespectralSpace TopologyByExample.HalfDisc) :=
  propLogic4 _ _ _ fact406 fact410 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact412 : ¬(TopologyByExample.BSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact411 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact413 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic61 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact414 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic11 _ _ _ fact401 fact408 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact415 : ¬(LocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact414 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact416 : ¬(TopologyByExample.CSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact415 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact417 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic61 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact418 : TopologyByExample.SoberSpace TopologyByExample.HalfDisc :=
  propLogic6 _ _ fact401 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact419 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc) :=
  propLogic40 _ _ _ fact418 fact415 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact420 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic61 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact421 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact393 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact422 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact421 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact423 : ¬(CompactSpace (sp38)) :=
  propLogic61 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact424 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic61 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact425 : ¬(PrespectralSpace (sp38)) :=
  propLogic61 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact426 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic63 _ _ _ Shared01.fact1387 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact427 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact422 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact428 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic61 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact429 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic61 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact430 : ¬(Finite TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact422 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact431 : ¬(Finite (sp38)) :=
  propLogic61 _ _ _ fact430 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact432 : Cardinal.mk TopologyByExample.HalfDisc = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.halfDisc
private theorem fact433 : ¬(Cardinal.mk TopologyByExample.HalfDisc < Cardinal.continuum) :=
  propLogic94 _ _ fact432 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact434 : ¬(Countable TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact433 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)))
private theorem fact435 : ¬(Countable (sp38)) :=
  propLogic61 _ _ _ fact434 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact436 : FirstCountableTopology TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.firstCountableTopology
private theorem fact437 : FirstCountableTopology (sp38) :=
  propLogic64 _ _ _ fact436 Shared01.fact1397 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact438 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
private theorem fact439 : ¬(∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic94 _ _ fact438 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact440 : ¬(LindelofSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact439 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.HalfDisc)))
private theorem fact441 : ¬(SecondCountableTopology TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact440 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HalfDisc)))
private theorem fact442 : ¬(SecondCountableTopology (sp38)) :=
  propLogic61 _ _ _ fact441 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact443 : ¬(BaireSpace (sp38)) :=
  propLogic63 _ _ _ Shared01.fact1385 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact444 : T0Space TopologyByExample.HalfDisc :=
  propLogic6 _ _ fact402 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact445 : T0Space (sp38) :=
  propLogic64 _ _ _ fact444 Shared01.fact1408 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact446 : TopologyByExample.TDSpace (sp54) :=
  propLogic64 _ _ _ fact403 Shared03.fact1272 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact447 : ¬(T1Space (sp54)) :=
  propLogic63 _ _ _ Shared03.fact1274 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact448 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic63 _ _ _ Shared03.fact1265 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact449 : ¬(T2Space (sp54)) :=
  propLogic63 _ _ _ Shared03.fact1276 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact450 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic63 _ _ _ Shared03.fact1260 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact451 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic63 _ _ _ Shared03.fact1277 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact452 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic63 _ _ _ Shared03.fact1271 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact453 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic61 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact454 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic61 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact455 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic61 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact456 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic61 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact457 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic61 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact458 : ¬(CompactSpace (sp54)) :=
  propLogic61 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact459 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic61 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact460 : ¬(PrespectralSpace (sp54)) :=
  propLogic61 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact461 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic63 _ _ _ Shared03.fact1254 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact462 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic61 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact463 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic61 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact464 : ¬(Finite (sp54)) :=
  propLogic61 _ _ _ fact430 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact465 : ¬(Countable (sp54)) :=
  propLogic61 _ _ _ fact434 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact466 : FirstCountableTopology (sp54) :=
  propLogic64 _ _ _ fact436 Shared03.fact1263 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact467 : ¬(SecondCountableTopology (sp54)) :=
  propLogic61 _ _ _ fact441 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact468 : ¬(BaireSpace (sp54)) :=
  propLogic63 _ _ _ Shared03.fact1250 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact469 : T0Space (sp54) :=
  propLogic64 _ _ _ fact444 Shared03.fact1273 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact470 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic63 _ _ _ Shared03.fact425 («conditional_rule.sum-t-d» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact471 : ¬(T1Space (sp19)) :=
  propLogic63 _ _ _ Shared03.fact1776 («conditional_rule.sum-t1» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact472 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic63 _ _ _ Shared01.fact1165 («conditional_rule.sum-kc-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact473 : ¬(T2Space (sp19)) :=
  propLogic63 _ _ _ Shared01.fact1173 («conditional_rule.sum-t2» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact474 : TopologyByExample.DSpace TopologyByExample.HalfDisc :=
  propLogic6 _ _ fact402 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact475 : TopologyByExample.DSpace (sp72) :=
  propLogic54 _ _ _ fact474 Shared03.fact65 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact476 : TopologyByExample.DSpace (sp19) :=
  propLogic64 _ _ _ fact475 Shared03.fact396 («conditional_rule.sum-d-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact477 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic63 _ _ _ Shared03.fact434 («conditional_rule.sum-well-filtered» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact478 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic63 _ _ _ Shared03.fact422 («conditional_rule.sum-sober» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact479 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic63 _ _ _ Shared03.fact359 («conditional_rule.sum-alexandrov» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact480 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic63 _ _ _ Shared03.fact416 («conditional_rule.sum-scott» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact481 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic63 _ _ _ Shared03.fact365 («conditional_rule.sum-b-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact482 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic63 _ _ _ Shared03.fact369 («conditional_rule.sum-c-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition483 : Nonempty TopologyByExample.HalfDisc := by
  have h978 : Nonempty TopologyByExample.HalfDisc := inferInstance
  exact h978
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition484 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h980 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h980
private theorem fact485 : ¬(TopologyByExample.CoreCompactSpace (sp72)) :=
  have _h979 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h981 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic61 _ _ _ fact419 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact486 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic61 _ _ _ fact485 («conditional_rule.sum-core-compact» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact487 : ¬(CompactSpace (sp72)) :=
  have _h986 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h987 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic61 _ _ _ fact422 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact488 : ¬(CompactSpace (sp19)) :=
  propLogic61 _ _ _ fact487 («conditional_rule.sum-compact» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact489 : ¬(LocallyCompactSpace (sp72)) :=
  have _h992 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h993 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic140 _ _ _ fact415 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact490 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic61 _ _ _ fact489 («conditional_rule.sum-locally-compact» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact491 : ¬(PrespectralSpace (sp72)) :=
  have _h998 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h999 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic61 _ _ _ fact411 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact492 : ¬(PrespectralSpace (sp19)) :=
  propLogic61 _ _ _ fact491 («conditional_rule.sum-compact-open-basis» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact493 : ¬(TopologyByExample.CoherentSpace (sp72)) :=
  have _h1004 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h1005 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic119 _ _ _ _ _ Shared03.fact61 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact494 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic61 _ _ _ fact493 («conditional_rule.sum-coherent» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact495 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  have _h1010 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h1011 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic63 _ _ _ Shared03.fact70 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact496 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic61 _ _ _ fact495 («conditional_rule.sum-noetherian» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact497 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic63 _ _ _ Shared01.fact1175 («conditional_rule.sum-zero-dimensional» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact498 : ¬(Finite (sp19)) :=
  propLogic63 _ _ _ Shared03.fact399 («conditional_rule.sum-finite» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact499 : ¬(Countable (sp72)) :=
  have _h1020 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h1021 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic63 _ _ _ Shared03.fact64 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact500 : ¬(Countable (sp19)) :=
  propLogic61 _ _ _ fact499 («conditional_rule.sum-countable» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact501 : FirstCountableTopology (sp72) :=
  propLogic54 _ _ _ fact436 Shared03.fact68 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact502 : FirstCountableTopology (sp19) :=
  propLogic64 _ _ _ fact501 Shared03.fact406 («conditional_rule.sum-first-countable» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact503 : ¬(SecondCountableTopology (sp72)) :=
  have _h1030 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic14 _ _ fact441 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact504 : ¬(SecondCountableTopology (sp19)) :=
  propLogic61 _ _ _ fact503 («conditional_rule.sum-second-countable» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact505 : ¬(BaireSpace (sp19)) :=
  propLogic63 _ _ _ Shared01.fact1154 («conditional_rule.sum-baire» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact506 : T0Space (sp72) :=
  propLogic54 _ _ _ fact444 Shared03.fact73 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact507 : T0Space (sp19) :=
  propLogic64 _ _ _ fact506 Shared03.fact429 («conditional_rule.sum-t0» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact508 : TopologyByExample.TDSpace (sp45) :=
  propLogic20 _ _ _ fact403 Shared02.fact1829 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact509 : ¬(T1Space (sp45)) :=
  propLogic27 _ _ _ Shared02.fact1834 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact510 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic27 _ _ _ Shared00.fact1053 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact511 : ¬(T2Space (sp45)) :=
  propLogic27 _ _ _ Shared00.fact1063 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact512 : TopologyByExample.DSpace (sp45) :=
  propLogic20 _ _ _ fact474 Shared02.fact1819 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact513 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic27 _ _ _ Shared00.fact1064 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact514 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic27 _ _ _ Shared00.fact1059 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact515 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic15 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact516 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic15 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact517 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic15 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact518 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic15 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact519 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic15 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact520 : ¬(CompactSpace (sp45)) :=
  propLogic15 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact521 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic15 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact522 : ¬(PrespectralSpace (sp45)) :=
  propLogic15 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact523 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic27 _ _ _ Shared00.fact1042 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact524 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic15 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact525 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic15 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact526 : ¬(Finite (sp45)) :=
  propLogic15 _ _ _ fact430 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact527 : ¬(Countable (sp45)) :=
  propLogic15 _ _ _ fact434 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact528 : FirstCountableTopology (sp45) :=
  propLogic20 _ _ _ fact436 Shared02.fact1822 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact529 : ¬(SecondCountableTopology (sp45)) :=
  propLogic15 _ _ _ fact441 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact530 : ¬(BaireSpace (sp45)) :=
  propLogic27 _ _ _ Shared00.fact1040 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact531 : T0Space (sp45) :=
  propLogic20 _ _ _ fact444 Shared02.fact1832 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact532 : TopologyByExample.TDSpace (sp57) :=
  propLogic20 _ _ _ fact403 Shared03.fact833 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact533 : T1Space (sp57) :=
  propLogic20 _ _ _ fact402 Shared02.fact1515 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact534 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic27 _ _ _ Shared00.fact1017 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact535 : ¬(T2Space (sp57)) :=
  propLogic27 _ _ _ Shared00.fact1030 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact536 : TopologyByExample.DSpace (sp57) :=
  propLogic20 _ _ _ fact474 Shared03.fact816 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact537 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic27 _ _ _ Shared03.fact839 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact538 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic27 _ _ _ Shared03.fact830 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact539 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic15 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact540 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic15 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact541 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic15 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact542 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic15 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact543 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic15 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact544 : ¬(CompactSpace (sp57)) :=
  propLogic15 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact545 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic15 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact546 : ¬(PrespectralSpace (sp57)) :=
  propLogic15 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact547 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic27 _ _ _ Shared03.fact812 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact548 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic15 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact549 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic15 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact550 : ¬(Finite (sp57)) :=
  propLogic15 _ _ _ fact430 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact551 : ¬(Countable (sp57)) :=
  propLogic15 _ _ _ fact434 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact552 : FirstCountableTopology (sp57) :=
  propLogic20 _ _ _ fact436 Shared03.fact820 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact553 : ¬(SecondCountableTopology (sp57)) :=
  propLogic15 _ _ _ fact441 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact554 : ¬(BaireSpace (sp57)) :=
  propLogic27 _ _ _ Shared03.fact808 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact555 : T0Space (sp57) :=
  propLogic20 _ _ _ fact444 Shared03.fact835 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact556 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic17 _ _ fact384 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition557 : Nonempty (sp38) := by
  have h1139 : Nonempty TopologyByExample.HalfDisc := condition483
  let : Nonempty TopologyByExample.HalfDisc := h1139
  have h1138 : Nonempty (sp38) := inferInstance
  exact h1138
private theorem fact558 : ¬(T1Space (sp15)) :=
  have _h1140 : Nonempty (sp38) := condition557
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact559 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h1143 : Nonempty (sp38) := condition557
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact560 : ¬(T2Space (sp15)) :=
  have _h1146 : Nonempty (sp38) := condition557
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact561 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic17 _ _ fact388 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact562 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic17 _ _ fact389 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact563 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic17 _ _ fact390 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact564 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic17 _ _ fact397 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact565 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic17 _ _ fact405 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact566 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic17 _ _ fact413 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact567 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic17 _ _ fact417 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact568 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic17 _ _ fact420 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact569 : CompactSpace (sp15) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact570 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic17 _ _ fact424 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact571 : ¬(PrespectralSpace (sp15)) :=
  propLogic17 _ _ fact425 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact572 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic17 _ _ fact426 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact573 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic17 _ _ fact428 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact574 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h1175 : Nonempty (sp38) := condition557
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact575 : ¬(Finite (sp15)) :=
  propLogic17 _ _ fact431 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact576 : ¬(Countable (sp15)) :=
  propLogic17 _ _ fact435 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact577 : FirstCountableTopology (sp15) :=
  propLogic21 _ _ fact437 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact578 : ¬(SecondCountableTopology (sp15)) :=
  propLogic17 _ _ fact442 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact579 : ¬(BaireSpace (sp15)) :=
  propLogic17 _ _ fact443 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact580 : T0Space (sp15) :=
  propLogic21 _ _ fact445 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact581 : TopologyByExample.TDSpace (sp27) :=
  propLogic21 _ _ fact446 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition582 : Nonempty (sp54) := by
  have h1193 : Nonempty TopologyByExample.HalfDisc := condition483
  let : Nonempty TopologyByExample.HalfDisc := h1193
  have h1192 : Nonempty (sp54) := inferInstance
  exact h1192
private theorem fact583 : ¬(T1Space (sp27)) :=
  have _h1194 : Nonempty (sp54) := condition582
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact584 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h1197 : Nonempty (sp54) := condition582
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact585 : ¬(T2Space (sp27)) :=
  have _h1200 : Nonempty (sp54) := condition582
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact586 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic17 _ _ fact450 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact587 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic17 _ _ fact451 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact588 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic17 _ _ fact452 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact589 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic17 _ _ fact453 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact590 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic17 _ _ fact454 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact591 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic17 _ _ fact455 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact592 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic17 _ _ fact456 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact593 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic17 _ _ fact457 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact594 : CompactSpace (sp27) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact595 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic17 _ _ fact459 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact596 : ¬(PrespectralSpace (sp27)) :=
  propLogic17 _ _ fact460 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact597 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic17 _ _ fact461 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact598 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic17 _ _ fact462 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact599 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h1229 : Nonempty (sp54) := condition582
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact600 : ¬(Finite (sp27)) :=
  propLogic17 _ _ fact464 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact601 : ¬(Countable (sp27)) :=
  propLogic17 _ _ fact465 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact602 : FirstCountableTopology (sp27) :=
  propLogic21 _ _ fact466 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact603 : ¬(SecondCountableTopology (sp27)) :=
  propLogic17 _ _ fact467 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact604 : ¬(BaireSpace (sp27)) :=
  propLogic17 _ _ fact468 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact605 : T0Space (sp27) :=
  propLogic21 _ _ fact469 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact606 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic17 _ _ fact470 («conditional_rule.open-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition607 : Nonempty (sp72) := by
  have h1248 : Nonempty TopologyByExample.HalfDisc := condition483
  let : Nonempty TopologyByExample.HalfDisc := h1248
  have h1249 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1249
  have h1247 : Nonempty (sp72) := inferInstance
  exact h1247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition608 : Nonempty (sp19) := by
  have h1250 : Nonempty (sp72) := condition607
  let : Nonempty (sp72) := h1250
  have h1246 : Nonempty (sp19) := inferInstance
  exact h1246
private theorem fact609 : ¬(T1Space (sp7)) :=
  have _h1251 : Nonempty (sp19) := condition608
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp19)))
private theorem fact610 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h1254 : Nonempty (sp19) := condition608
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp19)))
private theorem fact611 : ¬(T2Space (sp7)) :=
  have _h1257 : Nonempty (sp19) := condition608
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp19)))
private theorem fact612 : TopologyByExample.DSpace (sp7) :=
  propLogic21 _ _ fact476 («conditional_rule.open-extension-d-space» (X := (sp19)))
private theorem fact613 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic17 _ _ fact477 («conditional_rule.open-extension-well-filtered» (X := (sp19)))
private theorem fact614 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic17 _ _ fact478 («conditional_rule.open-extension-sober» (X := (sp19)))
private theorem fact615 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic17 _ _ fact479 («conditional_rule.open-extension-alexandrov» (X := (sp19)))
private theorem fact616 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic17 _ _ fact480 («conditional_rule.open-extension-scott» (X := (sp19)))
private theorem fact617 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic17 _ _ fact481 («conditional_rule.open-extension-b-space» (X := (sp19)))
private theorem fact618 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic17 _ _ fact482 («conditional_rule.open-extension-c-space» (X := (sp19)))
private theorem fact619 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic17 _ _ fact486 («conditional_rule.open-extension-core-compact» (X := (sp19)))
private theorem fact620 : CompactSpace (sp7) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp19)))
private theorem fact621 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic17 _ _ fact490 («conditional_rule.open-extension-locally-compact» (X := (sp19)))
private theorem fact622 : ¬(PrespectralSpace (sp7)) :=
  propLogic17 _ _ fact492 («conditional_rule.open-extension-compact-open-basis» (X := (sp19)))
private theorem fact623 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic17 _ _ fact494 («conditional_rule.open-extension-coherent» (X := (sp19)))
private theorem fact624 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic17 _ _ fact496 («conditional_rule.open-extension-noetherian» (X := (sp19)))
private theorem fact625 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h1286 : Nonempty (sp19) := condition608
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact626 : ¬(Finite (sp7)) :=
  propLogic17 _ _ fact498 («conditional_rule.open-extension-finite» (X := (sp19)))
private theorem fact627 : ¬(Countable (sp7)) :=
  propLogic17 _ _ fact500 («conditional_rule.open-extension-countable» (X := (sp19)))
private theorem fact628 : FirstCountableTopology (sp7) :=
  propLogic21 _ _ fact502 («conditional_rule.open-extension-first-countable» (X := (sp19)))
private theorem fact629 : ¬(SecondCountableTopology (sp7)) :=
  propLogic17 _ _ fact504 («conditional_rule.open-extension-second-countable» (X := (sp19)))
private theorem fact630 : ¬(BaireSpace (sp7)) :=
  propLogic17 _ _ fact505 («conditional_rule.open-extension-baire» (X := (sp19)))
private theorem fact631 : T0Space (sp7) :=
  propLogic21 _ _ fact507 («conditional_rule.open-extension-t0» (X := (sp19)))
private theorem fact632 : TopologyByExample.TDSpace (sp31) :=
  propLogic21 _ _ fact532 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition633 : Nonempty (sp57) := by
  have h1304 : Nonempty TopologyByExample.HalfDisc := condition483
  let : Nonempty TopologyByExample.HalfDisc := h1304
  have h1303 : Nonempty (sp57) := inferInstance
  exact h1303
private theorem fact634 : ¬(T1Space (sp31)) :=
  have _h1305 : Nonempty (sp57) := condition633
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact635 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h1308 : Nonempty (sp57) := condition633
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact636 : ¬(T2Space (sp31)) :=
  have _h1311 : Nonempty (sp57) := condition633
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact637 : TopologyByExample.DSpace (sp31) :=
  propLogic21 _ _ fact536 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact638 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic17 _ _ fact537 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact639 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic17 _ _ fact538 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact640 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic17 _ _ fact539 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact641 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic17 _ _ fact540 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact642 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic17 _ _ fact541 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact643 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic17 _ _ fact542 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact644 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic17 _ _ fact543 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact645 : CompactSpace (sp31) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact646 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic17 _ _ fact545 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact647 : ¬(PrespectralSpace (sp31)) :=
  propLogic17 _ _ fact546 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact648 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic17 _ _ fact547 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact649 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic17 _ _ fact548 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact650 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h1340 : Nonempty (sp57) := condition633
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact651 : ¬(Finite (sp31)) :=
  propLogic17 _ _ fact550 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact652 : ¬(Countable (sp31)) :=
  propLogic17 _ _ fact551 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact653 : FirstCountableTopology (sp31) :=
  propLogic21 _ _ fact552 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact654 : ¬(SecondCountableTopology (sp31)) :=
  propLogic17 _ _ fact553 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact655 : ¬(BaireSpace (sp31)) :=
  propLogic17 _ _ fact554 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact656 : T0Space (sp31) :=
  propLogic21 _ _ fact555 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact657 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic63 _ _ _ Shared03.fact425 («conditional_rule.sum-t-d» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact658 : ¬(T1Space (sp17)) :=
  propLogic63 _ _ _ Shared03.fact1776 («conditional_rule.sum-t1» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact659 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic63 _ _ _ Shared01.fact1165 («conditional_rule.sum-kc-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact660 : ¬(T2Space (sp17)) :=
  propLogic63 _ _ _ Shared01.fact1173 («conditional_rule.sum-t2» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact661 : TopologyByExample.DSpace (sp70) :=
  propLogic54 _ _ _ Shared02.fact1501 Shared03.fact65 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact662 : TopologyByExample.DSpace (sp17) :=
  propLogic64 _ _ _ fact661 Shared03.fact396 («conditional_rule.sum-d-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact663 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic63 _ _ _ Shared03.fact434 («conditional_rule.sum-well-filtered» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact664 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic63 _ _ _ Shared03.fact422 («conditional_rule.sum-sober» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact665 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic63 _ _ _ Shared03.fact359 («conditional_rule.sum-alexandrov» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact666 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic63 _ _ _ Shared03.fact416 («conditional_rule.sum-scott» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact667 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic63 _ _ _ Shared03.fact365 («conditional_rule.sum-b-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact668 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic63 _ _ _ Shared03.fact369 («conditional_rule.sum-c-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact669 : TopologyByExample.CoreCompactSpace (sp70) :=
  propLogic54 _ _ _ Shared02.fact1494 Shared03.fact63 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact670 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic64 _ _ _ fact669 Shared03.fact384 («conditional_rule.sum-core-compact» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact671 : CompactSpace (sp70) :=
  propLogic54 _ _ _ Shared02.fact1487 Shared03.fact62 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact672 : CompactSpace (sp17) :=
  propLogic64 _ _ _ fact671 Shared03.fact376 («conditional_rule.sum-compact» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact673 : LocallyCompactSpace (sp70) :=
  propLogic54 _ _ _ Shared02.fact1493 Shared03.fact57 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact674 : LocallyCompactSpace (sp17) :=
  propLogic64 _ _ _ fact673 Shared01.fact1166 («conditional_rule.sum-locally-compact» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition675 : Nonempty TopologyByExample.Helly.Space := by
  have h1392 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h1392
private theorem fact676 : ¬(PrespectralSpace (sp70)) :=
  have _h1393 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h1394 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic61 _ _ _ Shared01.fact754 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact677 : ¬(PrespectralSpace (sp17)) :=
  propLogic61 _ _ _ fact676 («conditional_rule.sum-compact-open-basis» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact678 : ¬(TopologyByExample.CoherentSpace (sp70)) :=
  have _h1399 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h1400 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic119 _ _ _ _ _ Shared03.fact61 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact679 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic61 _ _ _ fact678 («conditional_rule.sum-coherent» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact680 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  have _h1405 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h1406 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic63 _ _ _ Shared03.fact70 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact681 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic61 _ _ _ fact680 («conditional_rule.sum-noetherian» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact682 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic63 _ _ _ Shared01.fact1175 («conditional_rule.sum-zero-dimensional» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact683 : ¬(Finite (sp17)) :=
  propLogic63 _ _ _ Shared03.fact399 («conditional_rule.sum-finite» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact684 : ¬(Countable (sp70)) :=
  have _h1415 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h1416 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic63 _ _ _ Shared03.fact64 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact685 : ¬(Countable (sp17)) :=
  propLogic61 _ _ _ fact684 («conditional_rule.sum-countable» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact686 : FirstCountableTopology (sp70) :=
  propLogic54 _ _ _ Shared02.fact1504 Shared03.fact68 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact687 : FirstCountableTopology (sp17) :=
  propLogic64 _ _ _ fact686 Shared03.fact406 («conditional_rule.sum-first-countable» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact688 : ¬(SecondCountableTopology (sp70)) :=
  have _h1425 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic14 _ _ Shared02.fact1507 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact689 : ¬(SecondCountableTopology (sp17)) :=
  propLogic61 _ _ _ fact688 («conditional_rule.sum-second-countable» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact690 : ¬(BaireSpace (sp17)) :=
  propLogic63 _ _ _ Shared01.fact1154 («conditional_rule.sum-baire» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact691 : T0Space (sp70) :=
  propLogic54 _ _ _ Shared02.fact1512 Shared03.fact73 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact692 : T0Space (sp17) :=
  propLogic64 _ _ _ fact691 Shared03.fact429 («conditional_rule.sum-t0» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact693 : TopologyByExample.TDSpace (sp44) :=
  propLogic20 _ _ _ Shared02.fact1509 Shared02.fact1829 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact694 : ¬(T1Space (sp44)) :=
  propLogic27 _ _ _ Shared02.fact1834 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact695 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic27 _ _ _ Shared00.fact1053 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact696 : ¬(T2Space (sp44)) :=
  propLogic27 _ _ _ Shared00.fact1063 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact697 : TopologyByExample.DSpace (sp44) :=
  propLogic20 _ _ _ Shared02.fact1501 Shared02.fact1819 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact698 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic27 _ _ _ Shared00.fact1064 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact699 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic27 _ _ _ Shared00.fact1059 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact700 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic15 _ _ _ Shared01.fact742 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact701 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic15 _ _ _ Shared01.fact765 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact702 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic15 _ _ _ Shared01.fact745 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact703 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic15 _ _ _ Shared01.fact744 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact704 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic20 _ _ _ Shared02.fact1494 Shared02.fact1814 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact705 : CompactSpace (sp44) :=
  propLogic20 _ _ _ Shared02.fact1487 Shared00.fact1043 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact706 : LocallyCompactSpace (sp44) :=
  propLogic20 _ _ _ Shared02.fact1493 Shared00.fact1054 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact707 : ¬(PrespectralSpace (sp44)) :=
  propLogic15 _ _ _ Shared01.fact754 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact708 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic27 _ _ _ Shared00.fact1042 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact709 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic15 _ _ _ Shared01.fact764 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact710 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic15 _ _ _ Shared01.fact753 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact711 : ¬(Finite (sp44)) :=
  propLogic15 _ _ _ Shared01.fact761 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact712 : ¬(Countable (sp44)) :=
  propLogic15 _ _ _ Shared02.fact1498 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact713 : FirstCountableTopology (sp44) :=
  propLogic20 _ _ _ Shared02.fact1504 Shared02.fact1822 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact714 : ¬(SecondCountableTopology (sp44)) :=
  propLogic15 _ _ _ Shared02.fact1507 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact715 : ¬(BaireSpace (sp44)) :=
  propLogic27 _ _ _ Shared00.fact1040 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact716 : T0Space (sp44) :=
  propLogic20 _ _ _ Shared02.fact1512 Shared02.fact1832 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact717 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic27 _ _ _ Shared00.fact1017 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact718 : ¬(T2Space (sp52)) :=
  propLogic27 _ _ _ Shared00.fact1030 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact719 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic27 _ _ _ Shared03.fact839 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact720 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic27 _ _ _ Shared03.fact830 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact721 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic15 _ _ _ Shared01.fact742 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact722 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic15 _ _ _ Shared01.fact765 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact723 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic15 _ _ _ Shared01.fact745 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact724 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic15 _ _ _ Shared01.fact744 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact725 : LocallyCompactSpace (sp52) :=
  propLogic20 _ _ _ Shared02.fact1493 Shared00.fact1018 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact726 : ¬(PrespectralSpace (sp52)) :=
  propLogic15 _ _ _ Shared01.fact754 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact727 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic27 _ _ _ Shared03.fact812 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact728 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic15 _ _ _ Shared01.fact764 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact729 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic15 _ _ _ Shared01.fact753 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact730 : ¬(Finite (sp52)) :=
  propLogic15 _ _ _ Shared01.fact761 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact731 : ¬(BaireSpace (sp52)) :=
  propLogic27 _ _ _ Shared03.fact808 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact732 : ¬(TopologyByExample.TDSpace (sp77)) :=
  propLogic28 _ _ _ Shared02.fact1399 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact733 : ¬(T1Space (sp77)) :=
  propLogic28 _ _ _ Shared02.fact1400 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact734 : ¬(TopologyByExample.KCSpace (sp77)) :=
  propLogic28 _ _ _ Shared02.fact1397 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact735 : ¬(T2Space (sp77)) :=
  propLogic28 _ _ _ Shared02.fact1401 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact736 : ¬(TopologyByExample.DSpace (sp77)) :=
  propLogic28 _ _ _ Shared03.fact934 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact737 : ¬(TopologyByExample.WellFilteredSpace (sp77)) :=
  propLogic28 _ _ _ Shared03.fact958 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact738 : ¬(TopologyByExample.SoberSpace (sp77)) :=
  propLogic28 _ _ _ Shared03.fact959 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact739 : ¬(AlexandrovDiscrete (sp77)) :=
  propLogic26 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact740 : ¬(TopologyByExample.ScottTopologySpace (sp77)) :=
  propLogic26 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact741 : ¬(TopologyByExample.BSpace (sp77)) :=
  propLogic26 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact742 : ¬(TopologyByExample.CSpace (sp77)) :=
  propLogic26 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact743 : ¬(TopologyByExample.CoreCompactSpace (sp77)) :=
  propLogic26 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact744 : ¬(CompactSpace (sp77)) :=
  propLogic26 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact745 : ¬(LocallyCompactSpace (sp77)) :=
  propLogic26 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact746 : ¬(PrespectralSpace (sp77)) :=
  propLogic26 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact747 : TopologyByExample.CoherentSpace TopologyByExample.HalfDisc :=
  propLogic6 _ _ fact406 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact748 : TopologyByExample.CoherentSpace (sp77) :=
  propLogic81 _ _ _ fact747 Shared02.fact836 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact749 : ¬(TopologicalSpace.NoetherianSpace (sp77)) :=
  propLogic26 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact750 : ¬(ZeroDimensionalSpace (sp77)) :=
  propLogic26 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact751 : ¬(Finite (sp77)) :=
  propLogic26 _ _ _ fact430 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact752 : ¬(Countable (sp77)) :=
  propLogic26 _ _ _ fact434 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact753 : FirstCountableTopology (sp77) :=
  propLogic81 _ _ _ fact436 Shared03.fact938 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact754 : ¬(SecondCountableTopology (sp77)) :=
  propLogic26 _ _ _ fact441 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact755 : ¬(BaireSpace (sp77)) :=
  propLogic28 _ _ _ Shared02.fact1391 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact756 : T0Space (sp77) :=
  propLogic81 _ _ _ fact444 Shared03.fact957 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact757 : TopologyByExample.TDSpace (sp78) :=
  propLogic81 _ _ _ fact403 Shared03.fact1134 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact758 : ¬(T1Space (sp78)) :=
  propLogic28 _ _ _ Shared03.fact1137 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact759 : ¬(TopologyByExample.KCSpace (sp78)) :=
  propLogic28 _ _ _ Shared03.fact1264 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact760 : ¬(T2Space (sp78)) :=
  propLogic28 _ _ _ Shared03.fact1275 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact761 : ¬(TopologyByExample.DSpace (sp78)) :=
  propLogic28 _ _ _ Shared03.fact882 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact762 : ¬(TopologyByExample.WellFilteredSpace (sp78)) :=
  propLogic28 _ _ _ Shared03.fact912 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact763 : ¬(TopologyByExample.SoberSpace (sp78)) :=
  propLogic28 _ _ _ Shared03.fact913 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact764 : ¬(AlexandrovDiscrete (sp78)) :=
  propLogic26 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact765 : ¬(TopologyByExample.ScottTopologySpace (sp78)) :=
  propLogic26 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact766 : ¬(TopologyByExample.BSpace (sp78)) :=
  propLogic26 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact767 : ¬(TopologyByExample.CSpace (sp78)) :=
  propLogic26 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact768 : ¬(TopologyByExample.CoreCompactSpace (sp78)) :=
  propLogic26 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact769 : ¬(CompactSpace (sp78)) :=
  propLogic26 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact770 : ¬(LocallyCompactSpace (sp78)) :=
  propLogic26 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact771 : ¬(PrespectralSpace (sp78)) :=
  propLogic26 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact772 : TopologyByExample.CoherentSpace (sp78) :=
  propLogic81 _ _ _ fact747 Shared03.fact861 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact773 : ¬(TopologicalSpace.NoetherianSpace (sp78)) :=
  propLogic26 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact774 : ¬(ZeroDimensionalSpace (sp78)) :=
  propLogic26 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact775 : ¬(Finite (sp78)) :=
  propLogic26 _ _ _ fact430 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact776 : ¬(Countable (sp78)) :=
  propLogic26 _ _ _ fact434 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact777 : FirstCountableTopology (sp78) :=
  propLogic81 _ _ _ fact436 Shared03.fact888 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact778 : ¬(SecondCountableTopology (sp78)) :=
  propLogic26 _ _ _ fact441 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact779 : ¬(BaireSpace (sp78)) :=
  propLogic28 _ _ _ Shared03.fact853 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact780 : T0Space (sp78) :=
  propLogic81 _ _ _ fact444 Shared03.fact911 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact781 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic27 _ _ _ Shared03.fact425 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact782 : ¬(T1Space (sp61)) :=
  propLogic27 _ _ _ Shared03.fact1776 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact783 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic27 _ _ _ Shared01.fact1165 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact784 : ¬(T2Space (sp61)) :=
  propLogic27 _ _ _ Shared01.fact1173 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact785 : TopologyByExample.DSpace (sp61) :=
  propLogic20 _ _ _ fact474 Shared03.fact396 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact786 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic27 _ _ _ Shared03.fact434 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact787 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic27 _ _ _ Shared03.fact422 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact788 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic15 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact789 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic15 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact790 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic15 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact791 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic15 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact792 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic15 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact793 : ¬(CompactSpace (sp61)) :=
  propLogic15 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact794 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic15 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact795 : ¬(PrespectralSpace (sp61)) :=
  propLogic15 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact796 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic20 _ _ _ fact747 Shared01.fact1157 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact797 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic15 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact798 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic15 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact799 : ¬(Finite (sp61)) :=
  propLogic15 _ _ _ fact430 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact800 : ¬(Countable (sp61)) :=
  propLogic15 _ _ _ fact434 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact801 : FirstCountableTopology (sp61) :=
  propLogic20 _ _ _ fact436 Shared03.fact406 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact802 : ¬(SecondCountableTopology (sp61)) :=
  propLogic15 _ _ _ fact441 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact803 : ¬(BaireSpace (sp61)) :=
  propLogic27 _ _ _ Shared01.fact1154 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact804 : T0Space (sp61) :=
  propLogic20 _ _ _ fact444 Shared03.fact429 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact805 : TopologyByExample.TDSpace (sp65) :=
  propLogic81 _ _ _ fact403 Shared01.fact905 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact806 : ¬(T1Space (sp65)) :=
  propLogic28 _ _ _ Shared01.fact907 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact807 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic28 _ _ _ Shared01.fact900 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact808 : ¬(T2Space (sp65)) :=
  propLogic28 _ _ _ Shared01.fact908 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact809 : TopologyByExample.DSpace (sp65) :=
  propLogic81 _ _ _ fact474 Shared01.fact897 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact810 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic28 _ _ _ Shared01.fact909 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact811 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic28 _ _ _ Shared01.fact904 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact812 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic26 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact813 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic26 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact814 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic26 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact815 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic26 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact816 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic26 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact817 : ¬(CompactSpace (sp65)) :=
  propLogic26 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact818 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic26 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact819 : ¬(PrespectralSpace (sp65)) :=
  propLogic26 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact820 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic81 _ _ _ fact747 Shared01.fact893 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact821 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic26 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact822 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic26 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact823 : ¬(Finite (sp65)) :=
  propLogic26 _ _ _ fact430 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact824 : ¬(Countable (sp65)) :=
  propLogic26 _ _ _ fact434 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact825 : FirstCountableTopology (sp65) :=
  propLogic81 _ _ _ fact436 Shared01.fact899 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact826 : ¬(SecondCountableTopology (sp65)) :=
  propLogic26 _ _ _ fact441 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact827 : ¬(BaireSpace (sp65)) :=
  propLogic28 _ _ _ Shared01.fact891 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact828 : T0Space (sp65) :=
  propLogic81 _ _ _ fact444 Shared01.fact906 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact829 : TopologyByExample.TDSpace (sp84) :=
  propLogic64 _ _ _ fact403 Shared03.fact832 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact830 : T1Space (sp84) :=
  propLogic64 _ _ _ fact402 Shared03.fact0 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact831 : ¬(TopologyByExample.KCSpace (sp84)) :=
  propLogic63 _ _ _ Shared03.fact38 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact832 : ¬(T2Space (sp84)) :=
  propLogic63 _ _ _ Shared03.fact15 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact833 : TopologyByExample.DSpace (sp84) :=
  propLogic64 _ _ _ fact474 Shared03.fact362 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact834 : ¬(TopologyByExample.WellFilteredSpace (sp84)) :=
  propLogic63 _ _ _ Shared03.fact7 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact835 : ¬(TopologyByExample.SoberSpace (sp84)) :=
  propLogic63 _ _ _ Shared03.fact8 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact836 : ¬(AlexandrovDiscrete (sp84)) :=
  propLogic63 _ _ _ Shared03.fact358 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact837 : ¬(TopologyByExample.ScottTopologySpace (sp84)) :=
  propLogic63 _ _ _ Shared03.fact415 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact838 : ¬(TopologyByExample.BSpace (sp84)) :=
  propLogic63 _ _ _ Shared03.fact364 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact839 : ¬(TopologyByExample.CSpace (sp84)) :=
  propLogic63 _ _ _ Shared03.fact363 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact840 : ¬(TopologyByExample.CoreCompactSpace (sp84)) :=
  propLogic61 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact841 : ¬(CompactSpace (sp84)) :=
  propLogic61 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact842 : ¬(LocallyCompactSpace (sp84)) :=
  propLogic61 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact843 : ¬(PrespectralSpace (sp84)) :=
  propLogic61 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact844 : TopologyByExample.CoherentSpace (sp84) :=
  propLogic64 _ _ _ fact747 Shared01.fact524 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact845 : ¬(TopologicalSpace.NoetherianSpace (sp84)) :=
  propLogic61 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact846 : ¬(ZeroDimensionalSpace (sp84)) :=
  propLogic63 _ _ _ Shared03.fact26 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact847 : ¬(Finite (sp84)) :=
  propLogic63 _ _ _ Shared03.fact35 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact848 : ¬(Countable (sp84)) :=
  propLogic61 _ _ _ fact434 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact849 : FirstCountableTopology (sp84) :=
  propLogic64 _ _ _ fact436 Shared03.fact14 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact850 : ¬(SecondCountableTopology (sp84)) :=
  propLogic61 _ _ _ fact441 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact851 : ¬(BaireSpace (sp84)) :=
  propLogic63 _ _ _ Shared03.fact807 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact852 : T0Space (sp84) :=
  propLogic64 _ _ _ fact444 Shared03.fact45 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact853 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic17 _ _ fact732 («conditional_rule.open-extension-t-d» (X := (sp77)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition854 : Nonempty (sp77) := by
  have h1758 : Nonempty TopologyByExample.HalfDisc := condition483
  let : Nonempty TopologyByExample.HalfDisc := h1758
  have h1757 : Nonempty (sp77) := inferInstance
  exact h1757
private theorem fact855 : ¬(T1Space (sp53)) :=
  have _h1759 : Nonempty (sp77) := condition854
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp77)))
private theorem fact856 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h1762 : Nonempty (sp77) := condition854
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp77)))
private theorem fact857 : ¬(T2Space (sp53)) :=
  have _h1765 : Nonempty (sp77) := condition854
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp77)))
private theorem fact858 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic17 _ _ fact736 («conditional_rule.open-extension-d-space» (X := (sp77)))
private theorem fact859 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic17 _ _ fact737 («conditional_rule.open-extension-well-filtered» (X := (sp77)))
private theorem fact860 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic17 _ _ fact738 («conditional_rule.open-extension-sober» (X := (sp77)))
private theorem fact861 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic17 _ _ fact739 («conditional_rule.open-extension-alexandrov» (X := (sp77)))
private theorem fact862 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic17 _ _ fact740 («conditional_rule.open-extension-scott» (X := (sp77)))
private theorem fact863 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic17 _ _ fact741 («conditional_rule.open-extension-b-space» (X := (sp77)))
private theorem fact864 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic17 _ _ fact742 («conditional_rule.open-extension-c-space» (X := (sp77)))
private theorem fact865 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic17 _ _ fact743 («conditional_rule.open-extension-core-compact» (X := (sp77)))
private theorem fact866 : CompactSpace (sp53) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp77)))
private theorem fact867 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic17 _ _ fact745 («conditional_rule.open-extension-locally-compact» (X := (sp77)))
private theorem fact868 : ¬(PrespectralSpace (sp53)) :=
  propLogic17 _ _ fact746 («conditional_rule.open-extension-compact-open-basis» (X := (sp77)))
private theorem fact869 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic21 _ _ fact748 («conditional_rule.open-extension-coherent» (X := (sp77)))
private theorem fact870 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic17 _ _ fact749 («conditional_rule.open-extension-noetherian» (X := (sp77)))
private theorem fact871 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h1794 : Nonempty (sp77) := condition854
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp77)))
private theorem fact872 : ¬(Finite (sp53)) :=
  propLogic17 _ _ fact751 («conditional_rule.open-extension-finite» (X := (sp77)))
private theorem fact873 : ¬(Countable (sp53)) :=
  propLogic17 _ _ fact752 («conditional_rule.open-extension-countable» (X := (sp77)))
private theorem fact874 : FirstCountableTopology (sp53) :=
  propLogic21 _ _ fact753 («conditional_rule.open-extension-first-countable» (X := (sp77)))
private theorem fact875 : ¬(SecondCountableTopology (sp53)) :=
  propLogic17 _ _ fact754 («conditional_rule.open-extension-second-countable» (X := (sp77)))
private theorem fact876 : ¬(BaireSpace (sp53)) :=
  propLogic17 _ _ fact755 («conditional_rule.open-extension-baire» (X := (sp77)))
private theorem fact877 : T0Space (sp53) :=
  propLogic21 _ _ fact756 («conditional_rule.open-extension-t0» (X := (sp77)))
private theorem fact878 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic17 _ _ fact781 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition879 : Nonempty (sp61) := by
  have h1812 : Nonempty TopologyByExample.HalfDisc := condition483
  let : Nonempty TopologyByExample.HalfDisc := h1812
  have h1811 : Nonempty (sp61) := inferInstance
  exact h1811
private theorem fact880 : ¬(T1Space (sp35)) :=
  have _h1813 : Nonempty (sp61) := condition879
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact881 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h1816 : Nonempty (sp61) := condition879
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact882 : ¬(T2Space (sp35)) :=
  have _h1819 : Nonempty (sp61) := condition879
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact883 : TopologyByExample.DSpace (sp35) :=
  propLogic21 _ _ fact785 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact884 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic17 _ _ fact786 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact885 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic17 _ _ fact787 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact886 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic17 _ _ fact788 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact887 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic17 _ _ fact789 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact888 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic17 _ _ fact790 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact889 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic17 _ _ fact791 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact890 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic17 _ _ fact792 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact891 : CompactSpace (sp35) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact892 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic17 _ _ fact794 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact893 : ¬(PrespectralSpace (sp35)) :=
  propLogic17 _ _ fact795 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact894 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic21 _ _ fact796 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact895 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic17 _ _ fact797 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact896 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1848 : Nonempty (sp61) := condition879
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact897 : ¬(Finite (sp35)) :=
  propLogic17 _ _ fact799 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact898 : ¬(Countable (sp35)) :=
  propLogic17 _ _ fact800 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact899 : FirstCountableTopology (sp35) :=
  propLogic21 _ _ fact801 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact900 : ¬(SecondCountableTopology (sp35)) :=
  propLogic17 _ _ fact802 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact901 : ¬(BaireSpace (sp35)) :=
  propLogic17 _ _ fact803 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact902 : T0Space (sp35) :=
  propLogic21 _ _ fact804 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact903 : TopologyByExample.TDSpace (sp66) :=
  propLogic21 _ _ fact829 («conditional_rule.open-extension-t-d» (X := (sp84)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition904 : Nonempty (sp84) := by
  have h1866 : Nonempty TopologyByExample.HalfDisc := condition483
  let : Nonempty TopologyByExample.HalfDisc := h1866
  have h1865 : Nonempty (sp84) := inferInstance
  exact h1865
private theorem fact905 : ¬(T1Space (sp66)) :=
  have _h1867 : Nonempty (sp84) := condition904
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp84)))
private theorem fact906 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h1870 : Nonempty (sp84) := condition904
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp84)))
private theorem fact907 : ¬(T2Space (sp66)) :=
  have _h1873 : Nonempty (sp84) := condition904
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp84)))
private theorem fact908 : TopologyByExample.DSpace (sp66) :=
  propLogic21 _ _ fact833 («conditional_rule.open-extension-d-space» (X := (sp84)))
private theorem fact909 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic17 _ _ fact834 («conditional_rule.open-extension-well-filtered» (X := (sp84)))
private theorem fact910 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic17 _ _ fact835 («conditional_rule.open-extension-sober» (X := (sp84)))
private theorem fact911 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic17 _ _ fact836 («conditional_rule.open-extension-alexandrov» (X := (sp84)))
private theorem fact912 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic17 _ _ fact837 («conditional_rule.open-extension-scott» (X := (sp84)))
private theorem fact913 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic17 _ _ fact838 («conditional_rule.open-extension-b-space» (X := (sp84)))
private theorem fact914 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic17 _ _ fact839 («conditional_rule.open-extension-c-space» (X := (sp84)))
private theorem fact915 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic17 _ _ fact840 («conditional_rule.open-extension-core-compact» (X := (sp84)))
private theorem fact916 : CompactSpace (sp66) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp84)))
private theorem fact917 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic17 _ _ fact842 («conditional_rule.open-extension-locally-compact» (X := (sp84)))
private theorem fact918 : ¬(PrespectralSpace (sp66)) :=
  propLogic17 _ _ fact843 («conditional_rule.open-extension-compact-open-basis» (X := (sp84)))
private theorem fact919 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic21 _ _ fact844 («conditional_rule.open-extension-coherent» (X := (sp84)))
private theorem fact920 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic17 _ _ fact845 («conditional_rule.open-extension-noetherian» (X := (sp84)))
private theorem fact921 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h1902 : Nonempty (sp84) := condition904
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp84)))
private theorem fact922 : ¬(Finite (sp66)) :=
  propLogic17 _ _ fact847 («conditional_rule.open-extension-finite» (X := (sp84)))
private theorem fact923 : ¬(Countable (sp66)) :=
  propLogic17 _ _ fact848 («conditional_rule.open-extension-countable» (X := (sp84)))
private theorem fact924 : FirstCountableTopology (sp66) :=
  propLogic21 _ _ fact849 («conditional_rule.open-extension-first-countable» (X := (sp84)))
private theorem fact925 : ¬(SecondCountableTopology (sp66)) :=
  propLogic17 _ _ fact850 («conditional_rule.open-extension-second-countable» (X := (sp84)))
private theorem fact926 : ¬(BaireSpace (sp66)) :=
  propLogic17 _ _ fact851 («conditional_rule.open-extension-baire» (X := (sp84)))
private theorem fact927 : T0Space (sp66) :=
  propLogic21 _ _ fact852 («conditional_rule.open-extension-t0» (X := (sp84)))
private theorem fact928 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic27 _ _ _ Shared03.fact425 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact929 : ¬(T1Space (sp58)) :=
  propLogic27 _ _ _ Shared03.fact1776 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact930 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic27 _ _ _ Shared01.fact1165 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact931 : ¬(T2Space (sp58)) :=
  propLogic27 _ _ _ Shared01.fact1173 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact932 : TopologyByExample.DSpace (sp58) :=
  propLogic20 _ _ _ Shared02.fact1501 Shared03.fact396 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact933 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic27 _ _ _ Shared03.fact434 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact934 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic27 _ _ _ Shared03.fact422 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact935 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic15 _ _ _ Shared01.fact742 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact936 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic15 _ _ _ Shared01.fact765 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact937 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic15 _ _ _ Shared01.fact745 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact938 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic15 _ _ _ Shared01.fact744 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact939 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic20 _ _ _ Shared02.fact1494 Shared03.fact384 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact940 : CompactSpace (sp58) :=
  propLogic20 _ _ _ Shared02.fact1487 Shared03.fact376 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact941 : LocallyCompactSpace (sp58) :=
  propLogic20 _ _ _ Shared02.fact1493 Shared01.fact1166 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact942 : ¬(PrespectralSpace (sp58)) :=
  propLogic15 _ _ _ Shared01.fact754 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact943 : TopologyByExample.CoherentSpace TopologyByExample.Helly.Space :=
  propLogic6 _ _ Shared01.fact747 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Helly.Space)))
private theorem fact944 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic20 _ _ _ fact943 Shared01.fact1157 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact945 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic15 _ _ _ Shared01.fact764 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact946 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic15 _ _ _ Shared01.fact753 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact947 : ¬(Finite (sp58)) :=
  propLogic15 _ _ _ Shared01.fact761 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact948 : ¬(Countable (sp58)) :=
  propLogic15 _ _ _ Shared02.fact1498 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact949 : FirstCountableTopology (sp58) :=
  propLogic20 _ _ _ Shared02.fact1504 Shared03.fact406 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact950 : ¬(SecondCountableTopology (sp58)) :=
  propLogic15 _ _ _ Shared02.fact1507 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact951 : ¬(BaireSpace (sp58)) :=
  propLogic27 _ _ _ Shared01.fact1154 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact952 : T0Space (sp58) :=
  propLogic20 _ _ _ Shared02.fact1512 Shared03.fact429 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact953 : TopologyByExample.TDSpace (sp83) :=
  propLogic64 _ _ _ Shared02.fact1509 Shared03.fact832 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact954 : T1Space (sp83) :=
  propLogic64 _ _ _ Shared02.fact1500 Shared03.fact0 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact955 : ¬(TopologyByExample.KCSpace (sp83)) :=
  propLogic63 _ _ _ Shared03.fact38 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact956 : ¬(T2Space (sp83)) :=
  propLogic63 _ _ _ Shared03.fact15 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact957 : TopologyByExample.DSpace (sp83) :=
  propLogic64 _ _ _ Shared02.fact1501 Shared03.fact362 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact958 : ¬(TopologyByExample.WellFilteredSpace (sp83)) :=
  propLogic63 _ _ _ Shared03.fact7 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact959 : ¬(TopologyByExample.SoberSpace (sp83)) :=
  propLogic63 _ _ _ Shared03.fact8 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact960 : ¬(AlexandrovDiscrete (sp83)) :=
  propLogic63 _ _ _ Shared03.fact358 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact961 : ¬(TopologyByExample.ScottTopologySpace (sp83)) :=
  propLogic63 _ _ _ Shared03.fact415 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact962 : ¬(TopologyByExample.BSpace (sp83)) :=
  propLogic63 _ _ _ Shared03.fact364 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact963 : ¬(TopologyByExample.CSpace (sp83)) :=
  propLogic63 _ _ _ Shared03.fact363 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact964 : TopologyByExample.CoreCompactSpace (sp83) :=
  propLogic64 _ _ _ Shared02.fact1494 Shared03.fact30 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact965 : CompactSpace (sp83) :=
  propLogic64 _ _ _ Shared02.fact1487 Shared03.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact966 : LocallyCompactSpace (sp83) :=
  propLogic64 _ _ _ Shared02.fact1493 Shared03.fact29 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact967 : ¬(PrespectralSpace (sp83)) :=
  propLogic61 _ _ _ Shared01.fact754 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact968 : TopologyByExample.CoherentSpace (sp83) :=
  propLogic64 _ _ _ fact943 Shared01.fact524 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact969 : ¬(TopologicalSpace.NoetherianSpace (sp83)) :=
  propLogic61 _ _ _ Shared01.fact764 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact970 : ¬(ZeroDimensionalSpace (sp83)) :=
  propLogic63 _ _ _ Shared03.fact26 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact971 : ¬(Finite (sp83)) :=
  propLogic63 _ _ _ Shared03.fact35 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact972 : ¬(Countable (sp83)) :=
  propLogic61 _ _ _ Shared02.fact1498 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact973 : FirstCountableTopology (sp83) :=
  propLogic64 _ _ _ Shared02.fact1504 Shared03.fact14 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact974 : ¬(SecondCountableTopology (sp83)) :=
  propLogic61 _ _ _ Shared02.fact1507 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact975 : ¬(BaireSpace (sp83)) :=
  propLogic63 _ _ _ Shared03.fact807 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact976 : T0Space (sp83) :=
  propLogic64 _ _ _ Shared02.fact1512 Shared03.fact45 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact977 : T2Space TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact978 : T1Space TopologyByExample.GillmanJerisonLambda :=
  propLogic6 _ _ fact977 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact979 : TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic6 _ _ fact978 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact980 : TopologyByExample.TDSpace (sp63) :=
  propLogic19 _ _ _ fact979 Shared02.fact1828 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition981 : Nonempty TopologyByExample.GillmanJerisonLambda := by
  have h2021 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  exact h2021
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition982 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h2023 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h2023
private theorem fact983 : ¬(T1Space (sp63)) :=
  have _h2022 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2024 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic28 _ _ _ Shared02.fact1299 («conditional_rule.product-t1» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact984 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h2027 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2028 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic72 _ _ _ Shared00.fact689 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact985 : ¬(T2Space (sp63)) :=
  have _h2031 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2032 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic28 _ _ _ Shared00.fact697 («conditional_rule.product-t2» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact986 : TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic6 _ _ fact978 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact987 : TopologyByExample.DSpace (sp63) :=
  propLogic19 _ _ _ fact986 Shared03.fact1585 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact988 : TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic6 _ _ fact977 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact989 : TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic10 _ _ fact988 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact990 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic19 _ _ _ fact989 Shared02.fact1213 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact991 : TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic6 _ _ fact977 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact992 : TopologyByExample.SoberSpace (sp63) :=
  propLogic19 _ _ _ fact991 Shared02.fact1208 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact993 : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
private theorem fact994 : ¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact993 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact995 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h2051 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2052 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ fact994 («conditional_rule.product-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact996 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic18 _ _ _ fact979 fact994 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact997 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h2057 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2058 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic29 _ _ _ _ _ fact996 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact998 : ¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic18 _ _ _ fact979 fact994 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact999 : ¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact998 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1000 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h2065 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2066 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ fact999 («conditional_rule.product-b-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1001 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h2069 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2070 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ fact998 («conditional_rule.product-c-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1002 : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact1003 : TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic6 _ _ fact1002 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1004 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic19 _ _ _ fact1003 Shared03.fact1368 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1005 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
private theorem fact1006 : ¬(CountablyCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact1005 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1007 : ¬(CompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact1006 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1008 : ¬(CompactSpace (sp63)) :=
  have _h2081 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2082 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ fact1007 («conditional_rule.product-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1009 : LocallyCompactSpace (sp63) :=
  propLogic19 _ _ _ fact1002 Shared03.fact1367 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1010 : PreconnectedSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact1011 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
private theorem fact1012 : ¬(IndiscreteTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact1011 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1013 : ¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic33 _ _ _ fact1010 fact1012 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1014 : ¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic4 _ _ _ fact988 fact1013 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1015 : ¬(PrespectralSpace (sp63)) :=
  have _h2093 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2094 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ fact1014 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1016 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  have _h2097 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2098 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic68 _ _ _ _ _ Shared03.fact1566 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1017 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact1007 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1018 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h2103 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2104 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ fact1017 («conditional_rule.product-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1019 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h2107 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2108 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ fact1013 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1020 : ¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact993 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1021 : ¬(Finite TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact1020 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1022 : ¬(Finite (sp63)) :=
  have _h2115 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2116 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ fact1021 («conditional_rule.product-finite» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1023 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_totallyPathDisconnectedSpace
private theorem fact1024 : ¬(Countable TopologyByExample.GillmanJerisonLambda) :=
  propLogic31 _ _ _ fact978 fact1023 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1025 : ¬(Countable (sp63)) :=
  have _h2121 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2122 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ fact1024 («conditional_rule.product-countable» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1026 : ¬(FirstCountableTopology (sp63)) :=
  have _h2125 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic14 _ _ fact993 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1027 : ¬(SecondCountableTopology (sp63)) :=
  have _h2128 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic14 _ _ fact1020 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1028 : WeaklyLocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic10 _ _ fact1002 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1029 : RegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic19 _ _ _ fact977 fact1028 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1030 : BaireSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic19 _ _ _ fact1029 fact1028 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1031 : BaireSpace (sp63) :=
  have _h2137 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2138 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic70 _ _ _ _ _ _ _ fact1030 Shared03.fact1367 Shared02.fact1213 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1032 : T0Space TopologyByExample.GillmanJerisonLambda :=
  propLogic6 _ _ fact978 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1033 : T0Space (sp63) :=
  propLogic19 _ _ _ fact1032 Shared03.fact1399 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1034 : TopologyByExample.TDSpace (sp71) :=
  propLogic2 _ _ fact979 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1035 : ¬(T1Space (sp71)) :=
  have _h2147 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1036 : ¬(TopologyByExample.KCSpace (sp71)) :=
  have _h2150 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1037 : ¬(T2Space (sp71)) :=
  have _h2153 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1038 : TopologyByExample.DSpace (sp71) :=
  propLogic2 _ _ fact986 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1039 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic2 _ _ fact989 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1040 : TopologyByExample.SoberSpace (sp71) :=
  propLogic2 _ _ fact991 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1041 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic14 _ _ fact994 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1042 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic137 _ _ _ fact996 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1043 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic8 _ _ fact999 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1044 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic8 _ _ fact998 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1045 : TopologyByExample.CoreCompactSpace (sp71) :=
  propLogic2 _ _ fact1003 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1046 : ¬(CompactSpace (sp71)) :=
  propLogic8 _ _ fact1007 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1047 : LocallyCompactSpace (sp71) :=
  propLogic2 _ _ fact1002 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1048 : ¬(PrespectralSpace (sp71)) :=
  propLogic8 _ _ fact1014 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1049 : TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic6 _ _ fact988 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1050 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic2 _ _ fact1049 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1051 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic8 _ _ fact1017 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1052 : ¬(ZeroDimensionalSpace (sp71)) :=
  have _h2184 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1053 : ¬(Finite (sp71)) :=
  propLogic8 _ _ fact1021 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1054 : ¬(Countable (sp71)) :=
  propLogic8 _ _ fact1024 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1055 : ¬(FirstCountableTopology (sp71)) :=
  propLogic8 _ _ fact993 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1056 : ¬(SecondCountableTopology (sp71)) :=
  propLogic8 _ _ fact1020 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1057 : BaireSpace (sp71) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1058 : T0Space (sp71) :=
  propLogic2 _ _ fact1032 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1059 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic17 _ _ fact225 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact1060 : ¬(T1Space (sp4)) :=
  have _h2201 : Nonempty (sp18) := condition298
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp18)))
private theorem fact1061 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h2204 : Nonempty (sp18) := condition298
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp18)))
private theorem fact1062 : ¬(T2Space (sp4)) :=
  have _h2207 : Nonempty (sp18) := condition298
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp18)))
private theorem fact1063 : TopologyByExample.DSpace (sp4) :=
  propLogic21 _ _ fact229 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1064 : TopologyByExample.WellFilteredSpace (sp4) :=
  propLogic21 _ _ fact230 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1065 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic17 _ _ fact231 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1066 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic16 _ _ fact232 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1067 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic25 _ _ _ fact233 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1068 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic17 _ _ fact234 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1069 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic17 _ _ fact235 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1070 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic17 _ _ fact236 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1071 : ¬(CompactSpace (sp4)) :=
  propLogic17 _ _ fact237 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1072 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic17 _ _ fact238 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1073 : ¬(PrespectralSpace (sp4)) :=
  propLogic17 _ _ fact239 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1074 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic17 _ _ fact240 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1075 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic17 _ _ fact241 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1076 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2236 : Nonempty (sp18) := condition298
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact1077 : ¬(Finite (sp4)) :=
  propLogic17 _ _ fact243 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1078 : Countable (sp4) :=
  propLogic21 _ _ fact244 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1079 : ¬(FirstCountableTopology (sp4)) :=
  propLogic17 _ _ fact245 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1080 : ¬(SecondCountableTopology (sp4)) :=
  propLogic17 _ _ fact246 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1081 : BaireSpace (sp4) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1082 : T0Space (sp4) :=
  propLogic21 _ _ fact248 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1083 : TopologyByExample.TDSpace (sp24) :=
  propLogic21 _ _ fact249 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact1084 : ¬(T1Space (sp24)) :=
  have _h2253 : Nonempty (sp55) := condition324
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp55)))
private theorem fact1085 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h2256 : Nonempty (sp55) := condition324
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp55)))
private theorem fact1086 : ¬(T2Space (sp24)) :=
  have _h2259 : Nonempty (sp55) := condition324
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp55)))
private theorem fact1087 : TopologyByExample.DSpace (sp24) :=
  propLogic21 _ _ fact253 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1088 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic21 _ _ fact254 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1089 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic17 _ _ fact255 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1090 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic16 _ _ fact256 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1091 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic25 _ _ _ fact257 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1092 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic17 _ _ fact258 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1093 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic17 _ _ fact259 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1094 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic17 _ _ fact260 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1095 : ¬(CompactSpace (sp24)) :=
  propLogic17 _ _ fact261 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1096 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic17 _ _ fact262 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1097 : ¬(PrespectralSpace (sp24)) :=
  propLogic17 _ _ fact263 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1098 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic17 _ _ fact264 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1099 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic17 _ _ fact265 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1100 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h2288 : Nonempty (sp55) := condition324
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1101 : ¬(Finite (sp24)) :=
  propLogic17 _ _ fact267 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1102 : Countable (sp24) :=
  propLogic21 _ _ fact268 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1103 : ¬(FirstCountableTopology (sp24)) :=
  propLogic17 _ _ fact269 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1104 : ¬(SecondCountableTopology (sp24)) :=
  propLogic17 _ _ fact270 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1105 : BaireSpace (sp24) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1106 : T0Space (sp24) :=
  propLogic21 _ _ fact272 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1107 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic8 _ _ fact297 («conditional_rule.closed-extension-t-d» (X := (sp6)))
private theorem fact1108 : ¬(T1Space (sp0)) :=
  propLogic3 _ _ fact1107 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1109 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic8 _ _ fact313 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact1110 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic3 _ _ fact1109 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1111 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp6)))
private theorem fact1112 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h2315 : Nonempty (sp18) := condition298
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp18)))
private theorem fact1113 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic14 _ _ fact1112 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp6)))
private theorem fact1114 : ¬(T2Space (sp0)) :=
  propLogic38 _ _ _ fact1111 fact1113 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1115 : TopologyByExample.DSpace (sp0) :=
  propLogic2 _ _ fact302 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1116 : TopologyByExample.WellFilteredSpace (sp0) :=
  propLogic2 _ _ fact303 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1117 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic8 _ _ fact304 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1118 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic14 _ _ fact305 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1119 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic137 _ _ _ fact306 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1120 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic8 _ _ fact307 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1121 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic8 _ _ fact308 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1122 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic8 _ _ fact309 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1123 : CompactSpace (sp0) :=
  propLogic2 _ _ fact310 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1124 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic8 _ _ fact311 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1125 : ¬(PrespectralSpace (sp0)) :=
  propLogic8 _ _ fact312 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1126 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic8 _ _ fact314 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1127 : LocallyPathConnectedSpace (sp0) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp6)))
private theorem fact1128 : LocallyConnectedSpace (sp0) :=
  propLogic6 _ _ fact1127 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp0)))
private theorem fact1129 : CountablyCompactSpace (sp6) :=
  propLogic5 _ («conditional_rule.open-extension-countably-compact» (X := (sp18)))
private theorem fact1130 : CountablyCompactSpace (sp0) :=
  propLogic2 _ _ fact1129 («conditional_rule.closed-extension-countably-compact» (X := (sp6)))
private theorem fact1131 : ¬(FirstCountableTopology (sp0)) :=
  propLogic8 _ _ fact318 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1132 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic33 _ _ _ fact1130 fact1131 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp0)))
private theorem fact1133 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic33 _ _ _ fact1128 fact1132 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp0)))
private theorem fact1134 : ¬(Finite (sp0)) :=
  propLogic8 _ _ fact316 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1135 : Countable (sp0) :=
  propLogic2 _ _ fact317 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1136 : ¬(SecondCountableTopology (sp0)) :=
  propLogic8 _ _ fact319 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1137 : BaireSpace (sp0) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1138 : T0Space (sp0) :=
  propLogic2 _ _ fact321 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1139 : TopologyByExample.TDSpace (sp8) :=
  propLogic2 _ _ fact322 («conditional_rule.closed-extension-t-d» (X := (sp28)))
private theorem fact1140 : Countable (sp8) :=
  propLogic2 _ _ fact343 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1141 : TopologyByExample.UltraconnectedSpace (sp28) :=
  propLogic5 _ («conditional_rule.open-extension-ultraconnected» (X := (sp55)))
private theorem fact1142 : TopologyByExample.UltraconnectedSpace (sp8) :=
  propLogic2 _ _ fact1141 («conditional_rule.closed-extension-ultraconnected» (X := (sp28)))
private theorem fact1143 : NormalSpace (sp8) :=
  propLogic6 _ _ fact1142 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp8)))
private theorem fact1144 : CountablyCompactSpace (sp28) :=
  propLogic5 _ («conditional_rule.open-extension-countably-compact» (X := (sp55)))
private theorem fact1145 : CountablyCompactSpace (sp8) :=
  propLogic2 _ _ fact1144 («conditional_rule.closed-extension-countably-compact» (X := (sp28)))
private theorem fact1146 : ¬(FirstCountableTopology (sp8)) :=
  propLogic8 _ _ fact344 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1147 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic33 _ _ _ fact1145 fact1146 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp8)))
private theorem fact1148 : ¬(T1Space (sp8)) :=
  propLogic7 _ _ _ _ fact1140 fact1143 fact1147 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp8)))
private theorem fact1149 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic8 _ _ fact339 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1150 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic3 _ _ fact1149 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp8)))
private theorem fact1151 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp28)))
private theorem fact1152 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp28)) :=
  have _h2396 : Nonempty (sp55) := condition324
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp55)))
private theorem fact1153 : ¬(TopologyByExample.ArcConnectedSpace (sp8)) :=
  propLogic14 _ _ fact1152 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp28)))
private theorem fact1154 : ¬(T2Space (sp8)) :=
  propLogic38 _ _ _ fact1151 fact1153 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp8)))
private theorem fact1155 : TopologyByExample.DSpace (sp8) :=
  propLogic2 _ _ fact328 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1156 : TopologyByExample.WellFilteredSpace (sp8) :=
  propLogic2 _ _ fact329 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1157 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic8 _ _ fact330 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1158 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic14 _ _ fact331 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1159 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic137 _ _ _ fact332 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1160 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic8 _ _ fact333 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1161 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic8 _ _ fact334 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1162 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic8 _ _ fact335 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1163 : CompactSpace (sp8) :=
  propLogic2 _ _ fact336 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1164 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic8 _ _ fact337 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1165 : ¬(PrespectralSpace (sp8)) :=
  propLogic8 _ _ fact338 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1166 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic8 _ _ fact340 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1167 : LocallyPathConnectedSpace (sp8) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp28)))
private theorem fact1168 : LocallyConnectedSpace (sp8) :=
  propLogic6 _ _ fact1167 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp8)))
private theorem fact1169 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic33 _ _ _ fact1168 fact1147 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp8)))
private theorem fact1170 : ¬(Finite (sp8)) :=
  propLogic8 _ _ fact342 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1171 : ¬(SecondCountableTopology (sp8)) :=
  propLogic8 _ _ fact345 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1172 : BaireSpace (sp8) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1173 : T0Space (sp8) :=
  propLogic2 _ _ fact347 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1174 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic17 _ _ fact384 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1175 : ¬(T1Space (sp14)) :=
  have _h2441 : Nonempty (sp38) := condition557
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1176 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2444 : Nonempty (sp38) := condition557
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1177 : ¬(T2Space (sp14)) :=
  have _h2447 : Nonempty (sp38) := condition557
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1178 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic17 _ _ fact388 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1179 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic17 _ _ fact389 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1180 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic17 _ _ fact390 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1181 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic16 _ _ fact397 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1182 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic25 _ _ _ fact405 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1183 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic17 _ _ fact413 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1184 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic17 _ _ fact417 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1185 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic17 _ _ fact420 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1186 : ¬(CompactSpace (sp14)) :=
  propLogic17 _ _ fact423 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1187 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic17 _ _ fact424 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1188 : ¬(PrespectralSpace (sp14)) :=
  propLogic17 _ _ fact425 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1189 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic17 _ _ fact426 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1190 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic17 _ _ fact428 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1191 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2476 : Nonempty (sp38) := condition557
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1192 : ¬(Finite (sp14)) :=
  propLogic17 _ _ fact431 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1193 : ¬(Countable (sp14)) :=
  propLogic17 _ _ fact435 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1194 : FirstCountableTopology (sp14) :=
  propLogic21 _ _ fact437 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1195 : ¬(SecondCountableTopology (sp14)) :=
  propLogic17 _ _ fact442 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1196 : BaireSpace (sp14) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1197 : T0Space (sp14) :=
  propLogic21 _ _ fact445 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1198 : TopologyByExample.TDSpace (sp34) :=
  propLogic20 _ _ _ fact403 Shared03.fact1047 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1199 : ¬(T1Space (sp34)) :=
  propLogic27 _ _ _ Shared03.fact1050 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1200 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic27 _ _ _ Shared03.fact1035 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1201 : ¬(T2Space (sp34)) :=
  propLogic27 _ _ _ Shared03.fact1051 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1202 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic27 _ _ _ Shared03.fact1031 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1203 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic27 _ _ _ Shared03.fact1052 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1204 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic27 _ _ _ Shared03.fact1045 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1205 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic15 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1206 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic15 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1207 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic15 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1208 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic15 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1209 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic15 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1210 : ¬(CompactSpace (sp34)) :=
  propLogic15 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1211 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic15 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1212 : ¬(PrespectralSpace (sp34)) :=
  propLogic15 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1213 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic27 _ _ _ Shared03.fact1019 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1214 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic15 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1215 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic15 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1216 : ¬(Finite (sp34)) :=
  propLogic15 _ _ _ fact430 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1217 : ¬(Countable (sp34)) :=
  propLogic15 _ _ _ fact434 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1218 : FirstCountableTopology (sp34) :=
  propLogic20 _ _ _ fact436 Shared03.fact1034 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1219 : ¬(SecondCountableTopology (sp34)) :=
  propLogic15 _ _ _ fact441 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1220 : BaireSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.baireSpace
private theorem fact1221 : BaireSpace (sp34) :=
  propLogic20 _ _ _ fact1220 Shared03.fact1017 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1222 : T0Space (sp34) :=
  propLogic20 _ _ _ fact444 Shared03.fact1048 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1223 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic17 _ _ fact470 («conditional_rule.closed-extension-t-d» (X := (sp19)))
private theorem fact1224 : ¬(T1Space (sp5)) :=
  have _h2541 : Nonempty (sp19) := condition608
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp19)))
private theorem fact1225 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h2544 : Nonempty (sp19) := condition608
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp19)))
private theorem fact1226 : ¬(T2Space (sp5)) :=
  have _h2547 : Nonempty (sp19) := condition608
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp19)))
private theorem fact1227 : TopologyByExample.DSpace (sp5) :=
  propLogic21 _ _ fact476 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact1228 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic17 _ _ fact477 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact1229 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic17 _ _ fact478 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact1230 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic16 _ _ fact479 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact1231 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic25 _ _ _ fact480 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact1232 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic17 _ _ fact481 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact1233 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic17 _ _ fact482 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact1234 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic17 _ _ fact486 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact1235 : ¬(CompactSpace (sp5)) :=
  propLogic17 _ _ fact488 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact1236 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic17 _ _ fact490 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact1237 : ¬(PrespectralSpace (sp5)) :=
  propLogic17 _ _ fact492 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact1238 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic17 _ _ fact494 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact1239 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic17 _ _ fact496 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact1240 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h2576 : Nonempty (sp19) := condition608
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact1241 : ¬(Finite (sp5)) :=
  propLogic17 _ _ fact498 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact1242 : ¬(Countable (sp5)) :=
  propLogic17 _ _ fact500 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact1243 : FirstCountableTopology (sp5) :=
  propLogic21 _ _ fact502 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact1244 : ¬(SecondCountableTopology (sp5)) :=
  propLogic17 _ _ fact504 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact1245 : BaireSpace (sp5) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact1246 : T0Space (sp5) :=
  propLogic21 _ _ fact507 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact1247 : TopologyByExample.TDSpace (sp25) :=
  propLogic21 _ _ fact532 («conditional_rule.closed-extension-t-d» (X := (sp57)))
private theorem fact1248 : ¬(T1Space (sp25)) :=
  have _h2593 : Nonempty (sp57) := condition633
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp57)))
private theorem fact1249 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h2596 : Nonempty (sp57) := condition633
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp57)))
private theorem fact1250 : ¬(T2Space (sp25)) :=
  have _h2599 : Nonempty (sp57) := condition633
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp57)))
private theorem fact1251 : TopologyByExample.DSpace (sp25) :=
  propLogic21 _ _ fact536 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact1252 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic17 _ _ fact537 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact1253 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic17 _ _ fact538 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact1254 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic16 _ _ fact539 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact1255 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic25 _ _ _ fact540 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact1256 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic17 _ _ fact541 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact1257 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic17 _ _ fact542 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact1258 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic17 _ _ fact543 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact1259 : ¬(CompactSpace (sp25)) :=
  propLogic17 _ _ fact544 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact1260 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic17 _ _ fact545 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact1261 : ¬(PrespectralSpace (sp25)) :=
  propLogic17 _ _ fact546 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact1262 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic17 _ _ fact547 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact1263 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic17 _ _ fact548 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact1264 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h2628 : Nonempty (sp57) := condition633
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1265 : ¬(Finite (sp25)) :=
  propLogic17 _ _ fact550 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact1266 : ¬(Countable (sp25)) :=
  propLogic17 _ _ fact551 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact1267 : FirstCountableTopology (sp25) :=
  propLogic21 _ _ fact552 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact1268 : ¬(SecondCountableTopology (sp25)) :=
  propLogic17 _ _ fact553 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact1269 : BaireSpace (sp25) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact1270 : T0Space (sp25) :=
  propLogic21 _ _ fact555 («conditional_rule.closed-extension-t0» (X := (sp57)))
private theorem fact1271 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic63 _ _ _ Shared02.fact1328 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1272 : ¬(T1Space (sp47)) :=
  propLogic63 _ _ _ Shared02.fact1331 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1273 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic63 _ _ _ Shared02.fact1320 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1274 : ¬(T2Space (sp47)) :=
  propLogic63 _ _ _ Shared02.fact1333 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1275 : TopologyByExample.DSpace (sp47) :=
  propLogic64 _ _ _ fact474 Shared02.fact1314 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1276 : TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc :=
  propLogic10 _ _ fact406 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1277 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic64 _ _ _ fact1276 Shared02.fact1335 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1278 : TopologyByExample.SoberSpace (sp47) :=
  propLogic64 _ _ _ fact418 Shared02.fact1327 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1279 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic61 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1280 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic61 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1281 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic61 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1282 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic61 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1283 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic61 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1284 : ¬(CompactSpace (sp47)) :=
  propLogic61 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1285 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic61 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1286 : ¬(PrespectralSpace (sp47)) :=
  propLogic61 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1287 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic63 _ _ _ Shared02.fact1309 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1288 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic61 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1289 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic61 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1290 : ¬(Finite (sp47)) :=
  propLogic61 _ _ _ fact430 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1291 : ¬(Countable (sp47)) :=
  propLogic61 _ _ _ fact434 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1292 : FirstCountableTopology (sp47) :=
  propLogic64 _ _ _ fact436 Shared02.fact1318 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1293 : ¬(SecondCountableTopology (sp47)) :=
  propLogic61 _ _ _ fact441 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1294 : BaireSpace (sp47) :=
  propLogic64 _ _ _ fact1220 Shared02.fact1305 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1295 : T0Space (sp47) :=
  propLogic64 _ _ _ fact444 Shared02.fact1329 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1296 : TopologyByExample.TDSpace (sp69) :=
  propLogic19 _ _ _ fact403 Shared02.fact1828 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1297 : ¬(T1Space (sp69)) :=
  have _h2695 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2696 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic28 _ _ _ Shared02.fact1299 («conditional_rule.product-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1298 : ¬(TopologyByExample.KCSpace (sp69)) :=
  have _h2699 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2700 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic72 _ _ _ Shared00.fact689 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1299 : ¬(T2Space (sp69)) :=
  have _h2703 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2704 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic28 _ _ _ Shared00.fact697 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1300 : TopologyByExample.DSpace (sp69) :=
  propLogic19 _ _ _ fact474 Shared03.fact1585 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1301 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic19 _ _ _ fact1276 Shared02.fact1213 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1302 : TopologyByExample.SoberSpace (sp69) :=
  propLogic19 _ _ _ fact418 Shared02.fact1208 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1303 : ¬(AlexandrovDiscrete (sp69)) :=
  have _h2713 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2714 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ fact396 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1304 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  have _h2717 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2718 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic29 _ _ _ _ _ fact404 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1305 : ¬(TopologyByExample.BSpace (sp69)) :=
  have _h2721 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2722 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ fact412 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1306 : ¬(TopologyByExample.CSpace (sp69)) :=
  have _h2725 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2726 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ fact416 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1307 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  have _h2729 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2730 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ fact419 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1308 : ¬(CompactSpace (sp69)) :=
  have _h2733 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2734 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ fact422 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1309 : ¬(LocallyCompactSpace (sp69)) :=
  have _h2737 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2738 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic69 _ _ _ fact415 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1310 : ¬(PrespectralSpace (sp69)) :=
  have _h2741 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2742 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ fact411 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1311 : ¬(TopologyByExample.CoherentSpace (sp69)) :=
  have _h2745 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2746 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic68 _ _ _ _ _ Shared03.fact1566 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1312 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  have _h2749 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2750 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ fact427 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1313 : ¬(ZeroDimensionalSpace (sp69)) :=
  have _h2753 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2754 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ fact410 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1314 : ¬(Finite (sp69)) :=
  have _h2757 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2758 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ fact430 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1315 : ¬(Countable (sp69)) :=
  have _h2761 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2762 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ fact434 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1316 : FirstCountableTopology (sp69) :=
  propLogic19 _ _ _ fact436 Shared03.fact1578 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1317 : ¬(SecondCountableTopology (sp69)) :=
  have _h2767 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic14 _ _ fact441 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1318 : BaireSpace (sp69) :=
  have _h2770 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2771 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic70 _ _ _ _ _ _ _ fact1220 Shared03.fact1367 Shared02.fact1213 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1319 : T0Space (sp69) :=
  propLogic19 _ _ _ fact444 Shared03.fact1399 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1320 : TopologyByExample.TDSpace (sp72) :=
  propLogic54 _ _ _ fact403 Shared03.fact72 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1321 : T1Space (sp72) :=
  propLogic54 _ _ _ fact402 Shared03.fact50 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1322 : ¬(TopologyByExample.KCSpace (sp72)) :=
  have _h2780 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2781 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic79 _ _ _ Shared03.fact69 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1323 : ¬(T2Space (sp72)) :=
  have _h2784 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2785 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic63 _ _ _ Shared03.fact74 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1324 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic54 _ _ _ fact1276 Shared03.fact59 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1325 : TopologyByExample.SoberSpace (sp72) :=
  propLogic54 _ _ _ fact418 Shared03.fact58 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1326 : ¬(AlexandrovDiscrete (sp72)) :=
  have _h2792 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2793 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic63 _ _ _ Shared03.fact53 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1327 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  have _h2796 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2797 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic80 _ _ _ _ _ Shared03.fact71 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1328 : ¬(TopologyByExample.BSpace (sp72)) :=
  have _h2800 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2801 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic63 _ _ _ Shared03.fact55 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1329 : ¬(TopologyByExample.CSpace (sp72)) :=
  have _h2804 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2805 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic63 _ _ _ Shared03.fact54 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1330 : ¬(ZeroDimensionalSpace (sp72)) :=
  have _h2808 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2809 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic63 _ _ _ Shared03.fact51 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1331 : ¬(Finite (sp72)) :=
  have _h2812 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2813 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic63 _ _ _ Shared03.fact66 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1332 : BaireSpace (sp72) :=
  have _h2816 : Nonempty TopologyByExample.HalfDisc := condition483
  have _h2817 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic82 _ _ _ _ _ _ _ fact1220 Shared03.fact57 Shared03.fact59 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1333 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic8 _ _ fact556 («conditional_rule.closed-extension-t-d» (X := (sp15)))
private theorem fact1334 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic8 _ _ fact561 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1335 : ¬(T1Space (sp2)) :=
  propLogic3 _ _ fact1334 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp2)))
private theorem fact1336 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic8 _ _ fact572 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1337 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic3 _ _ fact1336 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact1338 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp15)))
private theorem fact1339 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp15)) :=
  have _h2834 : Nonempty (sp38) := condition557
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact1340 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic14 _ _ fact1339 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp15)))
private theorem fact1341 : ¬(T2Space (sp2)) :=
  propLogic38 _ _ _ fact1338 fact1340 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1342 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic8 _ _ fact562 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1343 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic8 _ _ fact563 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1344 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic14 _ _ fact564 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1345 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic137 _ _ _ fact565 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1346 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic8 _ _ fact566 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1347 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic8 _ _ fact567 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1348 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic8 _ _ fact568 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1349 : CompactSpace (sp2) :=
  propLogic2 _ _ fact569 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1350 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic8 _ _ fact570 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1351 : ¬(PrespectralSpace (sp2)) :=
  propLogic8 _ _ fact571 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1352 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic8 _ _ fact573 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1353 : LocallyPathConnectedSpace (sp2) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp15)))
private theorem fact1354 : LocallyConnectedSpace (sp2) :=
  propLogic6 _ _ fact1353 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp2)))
private theorem fact1355 : LindelofSpace (sp15) :=
  propLogic5 _ («conditional_rule.open-extension-lindelof» (X := (sp38)))
private theorem fact1356 : LindelofSpace (sp2) :=
  propLogic2 _ _ fact1355 («conditional_rule.closed-extension-lindelof» (X := (sp15)))
private theorem fact1357 : ¬(HereditarilyLindelofSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact440 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (TopologyByExample.HalfDisc)))
private theorem fact1358 : ¬(HereditarilyLindelofSpace (sp38)) :=
  propLogic61 _ _ _ fact1357 («conditional_rule.sum-hereditarily-lindelof» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1359 : ¬(HereditarilyLindelofSpace (sp15)) :=
  propLogic17 _ _ fact1358 («conditional_rule.open-extension-hereditarily-lindelof» (X := (sp38)))
private theorem fact1360 : ¬(HereditarilyLindelofSpace (sp2)) :=
  propLogic8 _ _ fact1359 («conditional_rule.closed-extension-hereditarily-lindelof» (X := (sp15)))
private theorem fact1361 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic11 _ _ _ fact1356 fact1360 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp2)))
private theorem fact1362 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic33 _ _ _ fact1354 fact1361 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp2)))
private theorem fact1363 : ¬(Finite (sp2)) :=
  propLogic8 _ _ fact575 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1364 : ¬(Countable (sp2)) :=
  propLogic8 _ _ fact576 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1365 : FirstCountableTopology (sp2) :=
  propLogic2 _ _ fact577 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1366 : ¬(SecondCountableTopology (sp2)) :=
  propLogic8 _ _ fact578 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1367 : BaireSpace (sp2) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1368 : T0Space (sp2) :=
  propLogic2 _ _ fact580 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1369 : TopologyByExample.TDSpace (sp12) :=
  propLogic21 _ _ fact1198 («conditional_rule.open-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1370 : Nonempty (sp34) := by
  have h2896 : Nonempty TopologyByExample.HalfDisc := condition483
  let : Nonempty TopologyByExample.HalfDisc := h2896
  have h2895 : Nonempty (sp34) := inferInstance
  exact h2895
private theorem fact1371 : ¬(T1Space (sp12)) :=
  have _h2897 : Nonempty (sp34) := condition1370
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact1372 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2900 : Nonempty (sp34) := condition1370
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact1373 : ¬(T2Space (sp12)) :=
  have _h2903 : Nonempty (sp34) := condition1370
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact1374 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic17 _ _ fact1202 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact1375 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic17 _ _ fact1203 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact1376 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic17 _ _ fact1204 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact1377 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic17 _ _ fact1205 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact1378 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic17 _ _ fact1206 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact1379 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic17 _ _ fact1207 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact1380 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic17 _ _ fact1208 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact1381 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic17 _ _ fact1209 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact1382 : CompactSpace (sp12) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact1383 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic17 _ _ fact1211 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact1384 : ¬(PrespectralSpace (sp12)) :=
  propLogic17 _ _ fact1212 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact1385 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic17 _ _ fact1213 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact1386 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic17 _ _ fact1214 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact1387 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2932 : Nonempty (sp34) := condition1370
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1388 : ¬(Finite (sp12)) :=
  propLogic17 _ _ fact1216 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact1389 : ¬(Countable (sp12)) :=
  propLogic17 _ _ fact1217 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact1390 : FirstCountableTopology (sp12) :=
  propLogic21 _ _ fact1218 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact1391 : ¬(SecondCountableTopology (sp12)) :=
  propLogic17 _ _ fact1219 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact1392 : BaireSpace (sp12) :=
  propLogic21 _ _ fact1221 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact1393 : T0Space (sp12) :=
  propLogic21 _ _ fact1222 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact1394 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic8 _ _ fact606 («conditional_rule.closed-extension-t-d» (X := (sp7)))
private theorem fact1395 : ¬(T1Space (sp1)) :=
  propLogic3 _ _ fact1394 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp1)))
private theorem fact1396 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic8 _ _ fact623 («conditional_rule.closed-extension-coherent» (X := (sp7)))
private theorem fact1397 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic3 _ _ fact1396 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1398 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp7)))
private theorem fact1399 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h2959 : Nonempty (sp19) := condition608
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp19)))
private theorem fact1400 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic14 _ _ fact1399 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp7)))
private theorem fact1401 : ¬(T2Space (sp1)) :=
  propLogic38 _ _ _ fact1398 fact1400 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1402 : TopologyByExample.DSpace (sp1) :=
  propLogic2 _ _ fact612 («conditional_rule.closed-extension-d-space» (X := (sp7)))
private theorem fact1403 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic8 _ _ fact613 («conditional_rule.closed-extension-well-filtered» (X := (sp7)))
private theorem fact1404 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic8 _ _ fact614 («conditional_rule.closed-extension-sober» (X := (sp7)))
private theorem fact1405 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic14 _ _ fact615 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp7)))
private theorem fact1406 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic137 _ _ _ fact616 («conditional_rule.closed-extension-scott» (X := (sp7)))
private theorem fact1407 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic8 _ _ fact617 («conditional_rule.closed-extension-b-space» (X := (sp7)))
private theorem fact1408 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic8 _ _ fact618 («conditional_rule.closed-extension-c-space» (X := (sp7)))
private theorem fact1409 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic8 _ _ fact619 («conditional_rule.closed-extension-core-compact» (X := (sp7)))
private theorem fact1410 : CompactSpace (sp1) :=
  propLogic2 _ _ fact620 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact1411 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic8 _ _ fact621 («conditional_rule.closed-extension-locally-compact» (X := (sp7)))
private theorem fact1412 : ¬(PrespectralSpace (sp1)) :=
  propLogic8 _ _ fact622 («conditional_rule.closed-extension-compact-open-basis» (X := (sp7)))
private theorem fact1413 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic8 _ _ fact624 («conditional_rule.closed-extension-noetherian» (X := (sp7)))
private theorem fact1414 : LocallyPathConnectedSpace (sp1) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp7)))
private theorem fact1415 : LocallyConnectedSpace (sp1) :=
  propLogic6 _ _ fact1414 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact1416 : LindelofSpace (sp7) :=
  propLogic5 _ («conditional_rule.open-extension-lindelof» (X := (sp19)))
private theorem fact1417 : LindelofSpace (sp1) :=
  propLogic2 _ _ fact1416 («conditional_rule.closed-extension-lindelof» (X := (sp7)))
private theorem fact1418 : ¬(LindelofSpace (sp72)) :=
  have _h3002 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic14 _ _ fact440 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1419 : ¬(HereditarilyLindelofSpace (sp72)) :=
  propLogic1 _ _ fact1418 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (sp72)))
private theorem fact1420 : ¬(HereditarilyLindelofSpace (sp19)) :=
  propLogic61 _ _ _ fact1419 («conditional_rule.sum-hereditarily-lindelof» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1421 : ¬(HereditarilyLindelofSpace (sp7)) :=
  propLogic17 _ _ fact1420 («conditional_rule.open-extension-hereditarily-lindelof» (X := (sp19)))
private theorem fact1422 : ¬(HereditarilyLindelofSpace (sp1)) :=
  propLogic8 _ _ fact1421 («conditional_rule.closed-extension-hereditarily-lindelof» (X := (sp7)))
private theorem fact1423 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic11 _ _ _ fact1417 fact1422 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp1)))
private theorem fact1424 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic33 _ _ _ fact1415 fact1423 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact1425 : ¬(Finite (sp1)) :=
  propLogic8 _ _ fact626 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact1426 : ¬(Countable (sp1)) :=
  propLogic8 _ _ fact627 («conditional_rule.closed-extension-countable» (X := (sp7)))
private theorem fact1427 : FirstCountableTopology (sp1) :=
  propLogic2 _ _ fact628 («conditional_rule.closed-extension-first-countable» (X := (sp7)))
private theorem fact1428 : ¬(SecondCountableTopology (sp1)) :=
  propLogic8 _ _ fact629 («conditional_rule.closed-extension-second-countable» (X := (sp7)))
private theorem fact1429 : BaireSpace (sp1) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp7)))
private theorem fact1430 : T0Space (sp1) :=
  propLogic2 _ _ fact631 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact1431 : TopologyByExample.TDSpace (sp9) :=
  propLogic2 _ _ fact632 («conditional_rule.closed-extension-t-d» (X := (sp31)))
private theorem fact1432 : TopologyByExample.PathPreconnectedSpace (sp9) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp31)))
private theorem fact1433 : PreconnectedSpace (sp9) :=
  propLogic6 _ _ fact1432 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp9)))
private theorem fact1434 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic5 _ («conditional_rule.closed-extension-isolated-point» (X := (sp31)))
private theorem fact1435 : PreconnectedSpace (sp31) :=
  propLogic5 _ («conditional_rule.open-extension-connected» (X := (sp57)))
private theorem fact1436 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact408 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact1437 : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact1436 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1438 : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic33 _ _ _ fact392 fact1437 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
private theorem fact1439 : ¬(TotallyDisconnectedSpace (sp57)) :=
  propLogic15 _ _ _ fact1438 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1440 : ¬(TopologyByExample.HasDispersionPoint (sp31)) :=
  propLogic162 _ _ fact1439 («conditional_rule.open-extension-dispersion-point» (X := (sp57)))
private theorem fact1441 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
private theorem fact1442 : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogic163 _ _ _ fact1441 fact438 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
private theorem fact1443 : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact1442 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
private theorem fact1444 : ¬(CompletelyNormalSpace (sp57)) :=
  propLogic15 _ _ _ fact1443 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1445 : ¬(CompletelyNormalSpace (sp31)) :=
  propLogic17 _ _ fact1444 («conditional_rule.open-extension-completely-normal» (X := (sp57)))
private theorem fact1446 : ¬(TopologyByExample.BiconnectedSpace (sp31)) :=
  propLogic164 _ _ _ _ fact634 fact1440 fact1445 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp31)) (h1 := h1) (h3 := h3))
private theorem fact1447 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic165 _ _ _ fact1435 fact1446 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp31)))
private theorem fact1448 : ¬(Subsingleton (sp9)) :=
  propLogic3 _ _ fact1447 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp9)))
private theorem fact1449 : ¬(T1Space (sp9)) :=
  propLogic7 _ _ _ _ fact1433 fact1434 fact1448 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp9)))
private theorem fact1450 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic8 _ _ fact648 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1451 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic3 _ _ fact1450 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp9)))
private theorem fact1452 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp31)) :=
  have _h3065 : Nonempty (sp57) := condition633
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp57)))
private theorem fact1453 : ¬(TopologyByExample.ArcConnectedSpace (sp9)) :=
  propLogic14 _ _ fact1452 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp31)))
private theorem fact1454 : ¬(T2Space (sp9)) :=
  propLogic38 _ _ _ fact1432 fact1453 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp9)))
private theorem fact1455 : TopologyByExample.DSpace (sp9) :=
  propLogic2 _ _ fact637 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1456 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic8 _ _ fact638 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1457 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic8 _ _ fact639 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1458 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic14 _ _ fact640 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1459 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic137 _ _ _ fact641 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1460 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic8 _ _ fact642 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1461 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic8 _ _ fact643 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1462 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic8 _ _ fact644 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1463 : CompactSpace (sp9) :=
  propLogic2 _ _ fact645 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1464 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic8 _ _ fact646 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1465 : ¬(PrespectralSpace (sp9)) :=
  propLogic8 _ _ fact647 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1466 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic8 _ _ fact649 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1467 : LocallyPathConnectedSpace (sp9) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp31)))
private theorem fact1468 : LocallyConnectedSpace (sp9) :=
  propLogic6 _ _ fact1467 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp9)))
private theorem fact1469 : LindelofSpace (sp31) :=
  propLogic5 _ («conditional_rule.open-extension-lindelof» (X := (sp57)))
private theorem fact1470 : LindelofSpace (sp9) :=
  propLogic2 _ _ fact1469 («conditional_rule.closed-extension-lindelof» (X := (sp31)))
private theorem fact1471 : ¬(HereditarilyLindelofSpace (sp57)) :=
  propLogic15 _ _ _ fact1357 («conditional_rule.sum-hereditarily-lindelof» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1472 : ¬(HereditarilyLindelofSpace (sp31)) :=
  propLogic17 _ _ fact1471 («conditional_rule.open-extension-hereditarily-lindelof» (X := (sp57)))
private theorem fact1473 : ¬(HereditarilyLindelofSpace (sp9)) :=
  propLogic8 _ _ fact1472 («conditional_rule.closed-extension-hereditarily-lindelof» (X := (sp31)))
private theorem fact1474 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic11 _ _ _ fact1470 fact1473 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp9)))
private theorem fact1475 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic33 _ _ _ fact1468 fact1474 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp9)))
private theorem fact1476 : ¬(Finite (sp9)) :=
  propLogic8 _ _ fact651 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1477 : ¬(Countable (sp9)) :=
  propLogic8 _ _ fact652 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1478 : FirstCountableTopology (sp9) :=
  propLogic2 _ _ fact653 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1479 : ¬(SecondCountableTopology (sp9)) :=
  propLogic8 _ _ fact654 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1480 : BaireSpace (sp9) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1481 : T0Space (sp9) :=
  propLogic2 _ _ fact656 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1482 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic17 _ _ fact1271 («conditional_rule.open-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1483 : Nonempty (sp47) := by
  have h3127 : Nonempty TopologyByExample.HalfDisc := condition483
  let : Nonempty TopologyByExample.HalfDisc := h3127
  have h3126 : Nonempty (sp47) := inferInstance
  exact h3126
private theorem fact1484 : ¬(T1Space (sp22)) :=
  have _h3128 : Nonempty (sp47) := condition1483
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact1485 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h3131 : Nonempty (sp47) := condition1483
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact1486 : ¬(T2Space (sp22)) :=
  have _h3134 : Nonempty (sp47) := condition1483
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact1487 : TopologyByExample.DSpace (sp22) :=
  propLogic21 _ _ fact1275 («conditional_rule.open-extension-d-space» (X := (sp47)))
private theorem fact1488 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic21 _ _ fact1277 («conditional_rule.open-extension-well-filtered» (X := (sp47)))
private theorem fact1489 : TopologyByExample.SoberSpace (sp22) :=
  propLogic21 _ _ fact1278 («conditional_rule.open-extension-sober» (X := (sp47)))
private theorem fact1490 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic17 _ _ fact1279 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact1491 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic17 _ _ fact1280 («conditional_rule.open-extension-scott» (X := (sp47)))
private theorem fact1492 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic17 _ _ fact1281 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact1493 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic17 _ _ fact1282 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact1494 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic17 _ _ fact1283 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact1495 : CompactSpace (sp22) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp47)))
private theorem fact1496 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic17 _ _ fact1285 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact1497 : ¬(PrespectralSpace (sp22)) :=
  propLogic17 _ _ fact1286 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact1498 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic17 _ _ fact1287 («conditional_rule.open-extension-coherent» (X := (sp47)))
private theorem fact1499 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic17 _ _ fact1288 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact1500 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h3163 : Nonempty (sp47) := condition1483
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1501 : ¬(Finite (sp22)) :=
  propLogic17 _ _ fact1290 («conditional_rule.open-extension-finite» (X := (sp47)))
private theorem fact1502 : ¬(Countable (sp22)) :=
  propLogic17 _ _ fact1291 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact1503 : FirstCountableTopology (sp22) :=
  propLogic21 _ _ fact1292 («conditional_rule.open-extension-first-countable» (X := (sp47)))
private theorem fact1504 : ¬(SecondCountableTopology (sp22)) :=
  propLogic17 _ _ fact1293 («conditional_rule.open-extension-second-countable» (X := (sp47)))
private theorem fact1505 : BaireSpace (sp22) :=
  propLogic21 _ _ fact1294 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact1506 : T0Space (sp22) :=
  propLogic21 _ _ fact1295 («conditional_rule.open-extension-t0» (X := (sp47)))
private theorem fact1507 : TopologyByExample.TDSpace (sp42) :=
  propLogic21 _ _ fact1320 («conditional_rule.open-extension-t-d» (X := (sp72)))
private theorem fact1508 : ¬(T1Space (sp42)) :=
  have _h3180 : Nonempty (sp72) := condition607
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp72)))
private theorem fact1509 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h3183 : Nonempty (sp72) := condition607
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp72)))
private theorem fact1510 : ¬(T2Space (sp42)) :=
  have _h3186 : Nonempty (sp72) := condition607
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp72)))
private theorem fact1511 : TopologyByExample.DSpace (sp42) :=
  propLogic21 _ _ fact475 («conditional_rule.open-extension-d-space» (X := (sp72)))
private theorem fact1512 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic21 _ _ fact1324 («conditional_rule.open-extension-well-filtered» (X := (sp72)))
private theorem fact1513 : TopologyByExample.SoberSpace (sp42) :=
  propLogic21 _ _ fact1325 («conditional_rule.open-extension-sober» (X := (sp72)))
private theorem fact1514 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic17 _ _ fact1326 («conditional_rule.open-extension-alexandrov» (X := (sp72)))
private theorem fact1515 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic17 _ _ fact1327 («conditional_rule.open-extension-scott» (X := (sp72)))
private theorem fact1516 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic17 _ _ fact1328 («conditional_rule.open-extension-b-space» (X := (sp72)))
private theorem fact1517 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic17 _ _ fact1329 («conditional_rule.open-extension-c-space» (X := (sp72)))
private theorem fact1518 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic17 _ _ fact485 («conditional_rule.open-extension-core-compact» (X := (sp72)))
private theorem fact1519 : CompactSpace (sp42) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp72)))
private theorem fact1520 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic17 _ _ fact489 («conditional_rule.open-extension-locally-compact» (X := (sp72)))
private theorem fact1521 : ¬(PrespectralSpace (sp42)) :=
  propLogic17 _ _ fact491 («conditional_rule.open-extension-compact-open-basis» (X := (sp72)))
private theorem fact1522 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic17 _ _ fact493 («conditional_rule.open-extension-coherent» (X := (sp72)))
private theorem fact1523 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic17 _ _ fact495 («conditional_rule.open-extension-noetherian» (X := (sp72)))
private theorem fact1524 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h3215 : Nonempty (sp72) := condition607
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp72)))
private theorem fact1525 : ¬(Finite (sp42)) :=
  propLogic17 _ _ fact1331 («conditional_rule.open-extension-finite» (X := (sp72)))
private theorem fact1526 : ¬(Countable (sp42)) :=
  propLogic17 _ _ fact499 («conditional_rule.open-extension-countable» (X := (sp72)))
private theorem fact1527 : FirstCountableTopology (sp42) :=
  propLogic21 _ _ fact501 («conditional_rule.open-extension-first-countable» (X := (sp72)))
private theorem fact1528 : ¬(SecondCountableTopology (sp42)) :=
  propLogic17 _ _ fact503 («conditional_rule.open-extension-second-countable» (X := (sp72)))
private theorem fact1529 : BaireSpace (sp42) :=
  propLogic21 _ _ fact1332 («conditional_rule.open-extension-baire» (X := (sp72)))
private theorem fact1530 : T0Space (sp42) :=
  propLogic21 _ _ fact506 («conditional_rule.open-extension-t0» (X := (sp72)))
private theorem fact1531 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic17 _ _ fact657 («conditional_rule.closed-extension-t-d» (X := (sp17)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1532 : Nonempty (sp70) := by
  have h3234 : Nonempty TopologyByExample.Helly.Space := condition675
  let : Nonempty TopologyByExample.Helly.Space := h3234
  have h3235 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3235
  have h3233 : Nonempty (sp70) := inferInstance
  exact h3233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1533 : Nonempty (sp17) := by
  have h3236 : Nonempty (sp70) := condition1532
  let : Nonempty (sp70) := h3236
  have h3232 : Nonempty (sp17) := inferInstance
  exact h3232
private theorem fact1534 : ¬(T1Space (sp3)) :=
  have _h3237 : Nonempty (sp17) := condition1533
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp17)))
private theorem fact1535 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h3240 : Nonempty (sp17) := condition1533
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp17)))
private theorem fact1536 : ¬(T2Space (sp3)) :=
  have _h3243 : Nonempty (sp17) := condition1533
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp17)))
private theorem fact1537 : TopologyByExample.DSpace (sp3) :=
  propLogic21 _ _ fact662 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact1538 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic17 _ _ fact663 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact1539 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic17 _ _ fact664 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact1540 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic16 _ _ fact665 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact1541 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic25 _ _ _ fact666 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact1542 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic17 _ _ fact667 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact1543 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic17 _ _ fact668 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact1544 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic21 _ _ fact670 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact1545 : CompactSpace (sp3) :=
  propLogic21 _ _ fact672 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact1546 : LocallyCompactSpace (sp3) :=
  propLogic21 _ _ fact674 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact1547 : ¬(PrespectralSpace (sp3)) :=
  propLogic17 _ _ fact677 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact1548 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic17 _ _ fact679 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact1549 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic17 _ _ fact681 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact1550 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h3272 : Nonempty (sp17) := condition1533
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact1551 : ¬(Finite (sp3)) :=
  propLogic17 _ _ fact683 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact1552 : ¬(Countable (sp3)) :=
  propLogic17 _ _ fact685 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact1553 : FirstCountableTopology (sp3) :=
  propLogic21 _ _ fact687 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact1554 : ¬(SecondCountableTopology (sp3)) :=
  propLogic17 _ _ fact689 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact1555 : BaireSpace (sp3) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact1556 : T0Space (sp3) :=
  propLogic21 _ _ fact692 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact1557 : TopologyByExample.TDSpace (sp20) :=
  propLogic21 _ _ Shared02.fact1511 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1558 : Nonempty (sp52) := by
  have h3290 : Nonempty TopologyByExample.Helly.Space := condition675
  let : Nonempty TopologyByExample.Helly.Space := h3290
  have h3289 : Nonempty (sp52) := inferInstance
  exact h3289
private theorem fact1559 : ¬(T1Space (sp20)) :=
  have _h3291 : Nonempty (sp52) := condition1558
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1560 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h3294 : Nonempty (sp52) := condition1558
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1561 : ¬(T2Space (sp20)) :=
  have _h3297 : Nonempty (sp52) := condition1558
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1562 : TopologyByExample.DSpace (sp20) :=
  propLogic21 _ _ Shared02.fact1503 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1563 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic17 _ _ fact719 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1564 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic17 _ _ fact720 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1565 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic16 _ _ fact721 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1566 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic25 _ _ _ fact722 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1567 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic17 _ _ fact723 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1568 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic17 _ _ fact724 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1569 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic21 _ _ Shared02.fact1496 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1570 : CompactSpace (sp20) :=
  propLogic21 _ _ Shared02.fact1489 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1571 : LocallyCompactSpace (sp20) :=
  propLogic21 _ _ fact725 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1572 : ¬(PrespectralSpace (sp20)) :=
  propLogic17 _ _ fact726 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1573 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic17 _ _ fact727 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1574 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic17 _ _ fact728 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1575 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h3326 : Nonempty (sp52) := condition1558
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1576 : ¬(Finite (sp20)) :=
  propLogic17 _ _ fact730 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1577 : ¬(Countable (sp20)) :=
  propLogic17 _ _ Shared02.fact1499 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1578 : FirstCountableTopology (sp20) :=
  propLogic21 _ _ Shared02.fact1506 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1579 : ¬(SecondCountableTopology (sp20)) :=
  propLogic17 _ _ Shared02.fact1508 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1580 : BaireSpace (sp20) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1581 : T0Space (sp20) :=
  propLogic21 _ _ Shared02.fact1514 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1582 : TopologyByExample.TDSpace (sp68) :=
  propLogic19 _ _ _ Shared02.fact1509 Shared02.fact1828 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1583 : ¬(T1Space (sp68)) :=
  have _h3343 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3344 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic28 _ _ _ Shared02.fact1299 («conditional_rule.product-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1584 : ¬(TopologyByExample.KCSpace (sp68)) :=
  have _h3347 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3348 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic72 _ _ _ Shared00.fact689 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1585 : ¬(T2Space (sp68)) :=
  have _h3351 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3352 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic28 _ _ _ Shared00.fact697 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1586 : TopologyByExample.DSpace (sp68) :=
  propLogic19 _ _ _ Shared02.fact1501 Shared03.fact1585 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1587 : TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space :=
  propLogic10 _ _ Shared01.fact747 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Helly.Space)))
private theorem fact1588 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic19 _ _ _ fact1587 Shared02.fact1213 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1589 : TopologyByExample.SoberSpace TopologyByExample.Helly.Space :=
  propLogic6 _ _ Shared02.fact1490 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Helly.Space)))
private theorem fact1590 : TopologyByExample.SoberSpace (sp68) :=
  propLogic19 _ _ _ fact1589 Shared02.fact1208 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1591 : ¬(AlexandrovDiscrete (sp68)) :=
  have _h3365 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3366 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ Shared01.fact742 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1592 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  have _h3369 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3370 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic29 _ _ _ _ _ Shared01.fact765 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1593 : ¬(TopologyByExample.BSpace (sp68)) :=
  have _h3373 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3374 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ Shared01.fact745 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1594 : ¬(TopologyByExample.CSpace (sp68)) :=
  have _h3377 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3378 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ Shared01.fact744 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1595 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic19 _ _ _ Shared02.fact1494 Shared03.fact1368 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1596 : CompactSpace (sp68) :=
  propLogic19 _ _ _ Shared02.fact1487 Shared02.fact1184 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1597 : LocallyCompactSpace (sp68) :=
  propLogic19 _ _ _ Shared02.fact1493 Shared03.fact1367 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1598 : ¬(PrespectralSpace (sp68)) :=
  have _h3387 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3388 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ Shared01.fact754 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1599 : ¬(TopologyByExample.CoherentSpace (sp68)) :=
  have _h3391 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3392 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic68 _ _ _ _ _ Shared03.fact1566 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1600 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  have _h3395 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3396 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ Shared01.fact764 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1601 : ¬(ZeroDimensionalSpace (sp68)) :=
  have _h3399 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3400 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ Shared01.fact753 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1602 : ¬(Finite (sp68)) :=
  have _h3403 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3404 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ Shared01.fact761 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1603 : ¬(Countable (sp68)) :=
  have _h3407 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3408 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic26 _ _ _ Shared02.fact1498 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1604 : FirstCountableTopology (sp68) :=
  propLogic19 _ _ _ Shared02.fact1504 Shared03.fact1578 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1605 : ¬(SecondCountableTopology (sp68)) :=
  have _h3413 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic14 _ _ Shared02.fact1507 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1606 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic10 _ _ Shared02.fact1487 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact1607 : BaireSpace TopologyByExample.Helly.Space :=
  propLogic19 _ _ _ fact1606 Shared02.fact1492 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.Helly.Space)))
private theorem fact1608 : BaireSpace (sp68) :=
  have _h3420 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3421 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition982
  propLogic70 _ _ _ _ _ _ _ fact1607 Shared03.fact1367 Shared02.fact1213 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1609 : T0Space (sp68) :=
  propLogic19 _ _ _ Shared02.fact1512 Shared03.fact1399 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1610 : TopologyByExample.TDSpace (sp70) :=
  propLogic54 _ _ _ Shared02.fact1509 Shared03.fact72 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1611 : T1Space (sp70) :=
  propLogic54 _ _ _ Shared02.fact1500 Shared03.fact50 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1612 : ¬(TopologyByExample.KCSpace (sp70)) :=
  have _h3430 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3431 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic79 _ _ _ Shared03.fact69 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1613 : ¬(T2Space (sp70)) :=
  have _h3434 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3435 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic63 _ _ _ Shared03.fact74 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1614 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic54 _ _ _ fact1587 Shared03.fact59 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1615 : TopologyByExample.SoberSpace (sp70) :=
  propLogic54 _ _ _ fact1589 Shared03.fact58 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1616 : ¬(AlexandrovDiscrete (sp70)) :=
  have _h3442 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3443 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic63 _ _ _ Shared03.fact53 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1617 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  have _h3446 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3447 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic80 _ _ _ _ _ Shared03.fact71 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1618 : ¬(TopologyByExample.BSpace (sp70)) :=
  have _h3450 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3451 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic63 _ _ _ Shared03.fact55 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1619 : ¬(TopologyByExample.CSpace (sp70)) :=
  have _h3454 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3455 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic63 _ _ _ Shared03.fact54 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1620 : ¬(ZeroDimensionalSpace (sp70)) :=
  have _h3458 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3459 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic63 _ _ _ Shared03.fact51 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1621 : ¬(Finite (sp70)) :=
  have _h3462 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3463 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic63 _ _ _ Shared03.fact66 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1622 : BaireSpace (sp70) :=
  have _h3466 : Nonempty TopologyByExample.Helly.Space := condition675
  have _h3467 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition484
  propLogic82 _ _ _ _ _ _ _ fact1607 Shared03.fact57 Shared03.fact59 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1623 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic17 _ _ fact732 («conditional_rule.closed-extension-t-d» (X := (sp77)))
private theorem fact1624 : ¬(T1Space (sp50)) :=
  have _h3472 : Nonempty (sp77) := condition854
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp77)))
private theorem fact1625 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h3475 : Nonempty (sp77) := condition854
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp77)))
private theorem fact1626 : ¬(T2Space (sp50)) :=
  have _h3478 : Nonempty (sp77) := condition854
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp77)))
private theorem fact1627 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic17 _ _ fact736 («conditional_rule.closed-extension-d-space» (X := (sp77)))
private theorem fact1628 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic17 _ _ fact737 («conditional_rule.closed-extension-well-filtered» (X := (sp77)))
private theorem fact1629 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic17 _ _ fact738 («conditional_rule.closed-extension-sober» (X := (sp77)))
private theorem fact1630 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic16 _ _ fact739 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp77)))
private theorem fact1631 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic25 _ _ _ fact740 («conditional_rule.closed-extension-scott» (X := (sp77)))
private theorem fact1632 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic17 _ _ fact741 («conditional_rule.closed-extension-b-space» (X := (sp77)))
private theorem fact1633 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic17 _ _ fact742 («conditional_rule.closed-extension-c-space» (X := (sp77)))
private theorem fact1634 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic17 _ _ fact743 («conditional_rule.closed-extension-core-compact» (X := (sp77)))
private theorem fact1635 : ¬(CompactSpace (sp50)) :=
  propLogic17 _ _ fact744 («conditional_rule.closed-extension-compact» (X := (sp77)))
private theorem fact1636 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic17 _ _ fact745 («conditional_rule.closed-extension-locally-compact» (X := (sp77)))
private theorem fact1637 : ¬(PrespectralSpace (sp50)) :=
  propLogic17 _ _ fact746 («conditional_rule.closed-extension-compact-open-basis» (X := (sp77)))
private theorem fact1638 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic21 _ _ fact748 («conditional_rule.closed-extension-coherent» (X := (sp77)))
private theorem fact1639 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic17 _ _ fact749 («conditional_rule.closed-extension-noetherian» (X := (sp77)))
private theorem fact1640 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h3507 : Nonempty (sp77) := condition854
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp77)))
private theorem fact1641 : ¬(Finite (sp50)) :=
  propLogic17 _ _ fact751 («conditional_rule.closed-extension-finite» (X := (sp77)))
private theorem fact1642 : ¬(Countable (sp50)) :=
  propLogic17 _ _ fact752 («conditional_rule.closed-extension-countable» (X := (sp77)))
private theorem fact1643 : FirstCountableTopology (sp50) :=
  propLogic21 _ _ fact753 («conditional_rule.closed-extension-first-countable» (X := (sp77)))
private theorem fact1644 : ¬(SecondCountableTopology (sp50)) :=
  propLogic17 _ _ fact754 («conditional_rule.closed-extension-second-countable» (X := (sp77)))
private theorem fact1645 : BaireSpace (sp50) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp77)))
private theorem fact1646 : T0Space (sp50) :=
  propLogic21 _ _ fact756 («conditional_rule.closed-extension-t0» (X := (sp77)))
private theorem fact1647 : TopologyByExample.TDSpace (sp67) :=
  propLogic64 _ _ _ fact403 Shared03.fact1046 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1648 : ¬(T1Space (sp67)) :=
  propLogic63 _ _ _ Shared03.fact1049 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1649 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic63 _ _ _ Shared03.fact1082 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1650 : ¬(T2Space (sp67)) :=
  propLogic63 _ _ _ Shared03.fact1093 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1651 : ¬(TopologyByExample.DSpace (sp67)) :=
  propLogic63 _ _ _ Shared03.fact1030 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1652 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic63 _ _ _ Shared03.fact1043 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1653 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic63 _ _ _ Shared03.fact1044 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1654 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic61 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1655 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic63 _ _ _ Shared03.fact1078 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1656 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic61 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1657 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic61 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1658 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic61 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1659 : ¬(CompactSpace (sp67)) :=
  propLogic61 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1660 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic61 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1661 : ¬(PrespectralSpace (sp67)) :=
  propLogic61 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1662 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic64 _ _ _ fact747 Shared00.fact351 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1663 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic61 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1664 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic63 _ _ _ Shared03.fact1098 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1665 : ¬(Finite (sp67)) :=
  propLogic63 _ _ _ Shared03.fact1079 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1666 : ¬(Countable (sp67)) :=
  propLogic63 _ _ _ Shared03.fact1075 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1667 : FirstCountableTopology (sp67) :=
  propLogic64 _ _ _ fact436 Shared03.fact1033 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1668 : ¬(SecondCountableTopology (sp67)) :=
  propLogic63 _ _ _ Shared03.fact1040 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1669 : BaireSpace (sp67) :=
  propLogic64 _ _ _ fact1220 Shared03.fact1016 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1670 : T0Space (sp67) :=
  propLogic64 _ _ _ fact444 Shared03.fact1042 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1671 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic17 _ _ fact781 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1672 : ¬(T1Space (sp32)) :=
  have _h3572 : Nonempty (sp61) := condition879
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1673 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h3575 : Nonempty (sp61) := condition879
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1674 : ¬(T2Space (sp32)) :=
  have _h3578 : Nonempty (sp61) := condition879
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1675 : TopologyByExample.DSpace (sp32) :=
  propLogic21 _ _ fact785 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1676 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic17 _ _ fact786 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1677 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic17 _ _ fact787 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1678 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic16 _ _ fact788 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1679 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic25 _ _ _ fact789 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1680 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic17 _ _ fact790 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1681 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic17 _ _ fact791 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1682 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic17 _ _ fact792 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1683 : ¬(CompactSpace (sp32)) :=
  propLogic17 _ _ fact793 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1684 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic17 _ _ fact794 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1685 : ¬(PrespectralSpace (sp32)) :=
  propLogic17 _ _ fact795 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1686 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic21 _ _ fact796 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1687 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic17 _ _ fact797 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1688 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h3607 : Nonempty (sp61) := condition879
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1689 : ¬(Finite (sp32)) :=
  propLogic17 _ _ fact799 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1690 : ¬(Countable (sp32)) :=
  propLogic17 _ _ fact800 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1691 : FirstCountableTopology (sp32) :=
  propLogic21 _ _ fact801 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1692 : ¬(SecondCountableTopology (sp32)) :=
  propLogic17 _ _ fact802 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1693 : BaireSpace (sp32) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1694 : T0Space (sp32) :=
  propLogic21 _ _ fact804 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1695 : TopologyByExample.TDSpace (sp64) :=
  propLogic21 _ _ fact829 («conditional_rule.closed-extension-t-d» (X := (sp84)))
private theorem fact1696 : ¬(T1Space (sp64)) :=
  have _h3624 : Nonempty (sp84) := condition904
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp84)))
private theorem fact1697 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h3627 : Nonempty (sp84) := condition904
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp84)))
private theorem fact1698 : ¬(T2Space (sp64)) :=
  have _h3630 : Nonempty (sp84) := condition904
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp84)))
private theorem fact1699 : TopologyByExample.DSpace (sp64) :=
  propLogic21 _ _ fact833 («conditional_rule.closed-extension-d-space» (X := (sp84)))
private theorem fact1700 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic17 _ _ fact834 («conditional_rule.closed-extension-well-filtered» (X := (sp84)))
private theorem fact1701 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic17 _ _ fact835 («conditional_rule.closed-extension-sober» (X := (sp84)))
private theorem fact1702 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic16 _ _ fact836 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp84)))
private theorem fact1703 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic25 _ _ _ fact837 («conditional_rule.closed-extension-scott» (X := (sp84)))
private theorem fact1704 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic17 _ _ fact838 («conditional_rule.closed-extension-b-space» (X := (sp84)))
private theorem fact1705 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic17 _ _ fact839 («conditional_rule.closed-extension-c-space» (X := (sp84)))
private theorem fact1706 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic17 _ _ fact840 («conditional_rule.closed-extension-core-compact» (X := (sp84)))
private theorem fact1707 : ¬(CompactSpace (sp64)) :=
  propLogic17 _ _ fact841 («conditional_rule.closed-extension-compact» (X := (sp84)))
private theorem fact1708 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic17 _ _ fact842 («conditional_rule.closed-extension-locally-compact» (X := (sp84)))
private theorem fact1709 : ¬(PrespectralSpace (sp64)) :=
  propLogic17 _ _ fact843 («conditional_rule.closed-extension-compact-open-basis» (X := (sp84)))
private theorem fact1710 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic21 _ _ fact844 («conditional_rule.closed-extension-coherent» (X := (sp84)))
private theorem fact1711 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic17 _ _ fact845 («conditional_rule.closed-extension-noetherian» (X := (sp84)))
private theorem fact1712 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h3659 : Nonempty (sp84) := condition904
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp84)))
private theorem fact1713 : ¬(Finite (sp64)) :=
  propLogic17 _ _ fact847 («conditional_rule.closed-extension-finite» (X := (sp84)))
private theorem fact1714 : ¬(Countable (sp64)) :=
  propLogic17 _ _ fact848 («conditional_rule.closed-extension-countable» (X := (sp84)))
private theorem fact1715 : FirstCountableTopology (sp64) :=
  propLogic21 _ _ fact849 («conditional_rule.closed-extension-first-countable» (X := (sp84)))
private theorem fact1716 : ¬(SecondCountableTopology (sp64)) :=
  propLogic17 _ _ fact850 («conditional_rule.closed-extension-second-countable» (X := (sp84)))
private theorem fact1717 : BaireSpace (sp64) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp84)))
private theorem fact1718 : T0Space (sp64) :=
  propLogic21 _ _ fact852 («conditional_rule.closed-extension-t0» (X := (sp84)))
private theorem fact1719 : ¬(TopologyByExample.TDSpace (sp76)) :=
  propLogic28 _ _ _ Shared03.fact233 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1720 : ¬(T1Space (sp76)) :=
  propLogic28 _ _ _ Shared03.fact1505 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1721 : ¬(TopologyByExample.KCSpace (sp76)) :=
  propLogic28 _ _ _ Shared03.fact1496 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1722 : ¬(T2Space (sp76)) :=
  propLogic28 _ _ _ Shared03.fact1507 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1723 : TopologyByExample.DSpace (sp76) :=
  propLogic81 _ _ _ fact474 Shared03.fact395 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1724 : TopologyByExample.WellFilteredSpace (sp76) :=
  propLogic81 _ _ _ fact1276 Shared02.fact938 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1725 : TopologyByExample.SoberSpace (sp76) :=
  propLogic81 _ _ _ fact418 Shared02.fact937 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1726 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic26 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1727 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic26 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1728 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic26 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1729 : ¬(TopologyByExample.CSpace (sp76)) :=
  propLogic26 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1730 : ¬(TopologyByExample.CoreCompactSpace (sp76)) :=
  propLogic26 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1731 : ¬(CompactSpace (sp76)) :=
  propLogic26 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1732 : ¬(LocallyCompactSpace (sp76)) :=
  propLogic26 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1733 : ¬(PrespectralSpace (sp76)) :=
  propLogic26 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1734 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic81 _ _ _ fact747 Shared03.fact1463 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1735 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic26 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1736 : ¬(ZeroDimensionalSpace (sp76)) :=
  propLogic26 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1737 : ¬(Finite (sp76)) :=
  propLogic26 _ _ _ fact430 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1738 : ¬(Countable (sp76)) :=
  propLogic26 _ _ _ fact434 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1739 : FirstCountableTopology (sp76) :=
  propLogic81 _ _ _ fact436 Shared03.fact405 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1740 : ¬(SecondCountableTopology (sp76)) :=
  propLogic26 _ _ _ fact441 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1741 : BaireSpace (sp76) :=
  propLogic81 _ _ _ fact1220 Shared01.fact832 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1742 : T0Space (sp76) :=
  propLogic81 _ _ _ fact444 Shared03.fact239 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1743 : TopologyByExample.TDSpace (sp79) :=
  propLogic2 _ _ fact403 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1744 : ¬(T1Space (sp79)) :=
  have _h3724 : Nonempty TopologyByExample.HalfDisc := condition483
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1745 : ¬(TopologyByExample.KCSpace (sp79)) :=
  have _h3727 : Nonempty TopologyByExample.HalfDisc := condition483
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1746 : ¬(T2Space (sp79)) :=
  have _h3730 : Nonempty TopologyByExample.HalfDisc := condition483
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1747 : TopologyByExample.DSpace (sp79) :=
  propLogic2 _ _ fact474 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1748 : TopologyByExample.WellFilteredSpace (sp79) :=
  propLogic2 _ _ fact1276 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1749 : TopologyByExample.SoberSpace (sp79) :=
  propLogic2 _ _ fact418 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1750 : ¬(AlexandrovDiscrete (sp79)) :=
  propLogic14 _ _ fact396 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HalfDisc)))
private theorem fact1751 : ¬(TopologyByExample.ScottTopologySpace (sp79)) :=
  propLogic137 _ _ _ fact404 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1752 : ¬(TopologyByExample.BSpace (sp79)) :=
  propLogic8 _ _ fact412 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1753 : ¬(TopologyByExample.CSpace (sp79)) :=
  propLogic8 _ _ fact416 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1754 : ¬(TopologyByExample.CoreCompactSpace (sp79)) :=
  propLogic8 _ _ fact419 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1755 : ¬(CompactSpace (sp79)) :=
  propLogic8 _ _ fact422 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1756 : ¬(LocallyCompactSpace (sp79)) :=
  propLogic8 _ _ fact415 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1757 : ¬(PrespectralSpace (sp79)) :=
  propLogic8 _ _ fact411 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1758 : TopologyByExample.CoherentSpace (sp79) :=
  propLogic2 _ _ fact747 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1759 : ¬(TopologicalSpace.NoetherianSpace (sp79)) :=
  propLogic8 _ _ fact427 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1760 : ¬(ZeroDimensionalSpace (sp79)) :=
  have _h3759 : Nonempty TopologyByExample.HalfDisc := condition483
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1761 : ¬(Finite (sp79)) :=
  propLogic8 _ _ fact430 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1762 : ¬(Countable (sp79)) :=
  propLogic8 _ _ fact434 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1763 : FirstCountableTopology (sp79) :=
  propLogic2 _ _ fact436 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1764 : ¬(SecondCountableTopology (sp79)) :=
  propLogic8 _ _ fact441 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1765 : BaireSpace (sp79) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1766 : T0Space (sp79) :=
  propLogic2 _ _ fact444 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1767 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic8 _ _ fact853 («conditional_rule.closed-extension-t-d» (X := (sp53)))
private theorem fact1768 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic8 _ _ fact858 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1769 : ¬(T1Space (sp21)) :=
  propLogic3 _ _ fact1768 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp21)))
private theorem fact1770 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic8 _ _ fact859 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1771 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic1 _ _ fact1770 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp21)))
private theorem fact1772 : TopologyByExample.PathPreconnectedSpace (sp21) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp53)))
private theorem fact1773 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp53)) :=
  have _h3788 : Nonempty (sp77) := condition854
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp77)))
private theorem fact1774 : ¬(TopologyByExample.ArcConnectedSpace (sp21)) :=
  propLogic14 _ _ fact1773 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp53)))
private theorem fact1775 : ¬(T2Space (sp21)) :=
  propLogic38 _ _ _ fact1772 fact1774 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp21)))
private theorem fact1776 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic8 _ _ fact860 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1777 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic14 _ _ fact861 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1778 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic137 _ _ _ fact862 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1779 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic8 _ _ fact863 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1780 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic8 _ _ fact864 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1781 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic8 _ _ fact865 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1782 : CompactSpace (sp21) :=
  propLogic2 _ _ fact866 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1783 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic8 _ _ fact867 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1784 : ¬(PrespectralSpace (sp21)) :=
  propLogic8 _ _ fact868 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1785 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic2 _ _ fact869 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1786 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic8 _ _ fact870 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1787 : LocallyPathConnectedSpace (sp21) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp53)))
private theorem fact1788 : LocallyConnectedSpace (sp21) :=
  propLogic6 _ _ fact1787 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp21)))
private theorem fact1789 : LindelofSpace (sp53) :=
  propLogic5 _ («conditional_rule.open-extension-lindelof» (X := (sp77)))
private theorem fact1790 : LindelofSpace (sp21) :=
  propLogic2 _ _ fact1789 («conditional_rule.closed-extension-lindelof» (X := (sp53)))
private theorem fact1791 : ¬(HereditarilyLindelofSpace (sp77)) :=
  propLogic26 _ _ _ fact1357 («conditional_rule.sum-hereditarily-lindelof» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1792 : ¬(HereditarilyLindelofSpace (sp53)) :=
  propLogic17 _ _ fact1791 («conditional_rule.open-extension-hereditarily-lindelof» (X := (sp77)))
private theorem fact1793 : ¬(HereditarilyLindelofSpace (sp21)) :=
  propLogic8 _ _ fact1792 («conditional_rule.closed-extension-hereditarily-lindelof» (X := (sp53)))
private theorem fact1794 : ¬(PerfectlyNormalSpace (sp21)) :=
  propLogic11 _ _ _ fact1790 fact1793 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp21)))
private theorem fact1795 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic33 _ _ _ fact1788 fact1794 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp21)))
private theorem fact1796 : ¬(Finite (sp21)) :=
  propLogic8 _ _ fact872 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1797 : ¬(Countable (sp21)) :=
  propLogic8 _ _ fact873 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1798 : FirstCountableTopology (sp21) :=
  propLogic2 _ _ fact874 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1799 : ¬(SecondCountableTopology (sp21)) :=
  propLogic8 _ _ fact875 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1800 : BaireSpace (sp21) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1801 : T0Space (sp21) :=
  propLogic2 _ _ fact877 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1802 : TopologyByExample.TDSpace (sp37) :=
  propLogic21 _ _ fact1647 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1803 : Nonempty (sp67) := by
  have h3848 : Nonempty TopologyByExample.HalfDisc := condition483
  let : Nonempty TopologyByExample.HalfDisc := h3848
  have h3847 : Nonempty (sp67) := inferInstance
  exact h3847
private theorem fact1804 : ¬(T1Space (sp37)) :=
  have _h3849 : Nonempty (sp67) := condition1803
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact1805 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h3852 : Nonempty (sp67) := condition1803
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact1806 : ¬(T2Space (sp37)) :=
  have _h3855 : Nonempty (sp67) := condition1803
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact1807 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic17 _ _ fact1651 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact1808 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic17 _ _ fact1652 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact1809 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic17 _ _ fact1653 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact1810 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic17 _ _ fact1654 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact1811 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic17 _ _ fact1655 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact1812 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic17 _ _ fact1656 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact1813 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic17 _ _ fact1657 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact1814 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic17 _ _ fact1658 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact1815 : CompactSpace (sp37) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact1816 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic17 _ _ fact1660 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact1817 : ¬(PrespectralSpace (sp37)) :=
  propLogic17 _ _ fact1661 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact1818 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic21 _ _ fact1662 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact1819 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic17 _ _ fact1663 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact1820 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h3884 : Nonempty (sp67) := condition1803
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1821 : ¬(Finite (sp37)) :=
  propLogic17 _ _ fact1665 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact1822 : ¬(Countable (sp37)) :=
  propLogic17 _ _ fact1666 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact1823 : FirstCountableTopology (sp37) :=
  propLogic21 _ _ fact1667 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact1824 : ¬(SecondCountableTopology (sp37)) :=
  propLogic17 _ _ fact1668 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact1825 : BaireSpace (sp37) :=
  propLogic21 _ _ fact1669 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact1826 : T0Space (sp37) :=
  propLogic21 _ _ fact1670 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact1827 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic8 _ _ fact878 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1828 : ¬(T1Space (sp11)) :=
  propLogic3 _ _ fact1827 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp11)))
private theorem fact1829 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic8 _ _ fact884 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1830 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic1 _ _ fact1829 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp11)))
private theorem fact1831 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp35)))
private theorem fact1832 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp35)) :=
  have _h3911 : Nonempty (sp61) := condition879
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp61)))
private theorem fact1833 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic14 _ _ fact1832 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp35)))
private theorem fact1834 : ¬(T2Space (sp11)) :=
  propLogic38 _ _ _ fact1831 fact1833 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact1835 : TopologyByExample.DSpace (sp11) :=
  propLogic2 _ _ fact883 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1836 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic8 _ _ fact885 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1837 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic14 _ _ fact886 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1838 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic137 _ _ _ fact887 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1839 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic8 _ _ fact888 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1840 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic8 _ _ fact889 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1841 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic8 _ _ fact890 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1842 : CompactSpace (sp11) :=
  propLogic2 _ _ fact891 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1843 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic8 _ _ fact892 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1844 : ¬(PrespectralSpace (sp11)) :=
  propLogic8 _ _ fact893 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1845 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic2 _ _ fact894 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1846 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic8 _ _ fact895 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1847 : LocallyPathConnectedSpace (sp11) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp35)))
private theorem fact1848 : LocallyConnectedSpace (sp11) :=
  propLogic6 _ _ fact1847 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact1849 : LindelofSpace (sp35) :=
  propLogic5 _ («conditional_rule.open-extension-lindelof» (X := (sp61)))
private theorem fact1850 : LindelofSpace (sp11) :=
  propLogic2 _ _ fact1849 («conditional_rule.closed-extension-lindelof» (X := (sp35)))
private theorem fact1851 : ¬(HereditarilyLindelofSpace (sp61)) :=
  propLogic15 _ _ _ fact1357 («conditional_rule.sum-hereditarily-lindelof» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1852 : ¬(HereditarilyLindelofSpace (sp35)) :=
  propLogic17 _ _ fact1851 («conditional_rule.open-extension-hereditarily-lindelof» (X := (sp61)))
private theorem fact1853 : ¬(HereditarilyLindelofSpace (sp11)) :=
  propLogic8 _ _ fact1852 («conditional_rule.closed-extension-hereditarily-lindelof» (X := (sp35)))
private theorem fact1854 : ¬(PerfectlyNormalSpace (sp11)) :=
  propLogic11 _ _ _ fact1850 fact1853 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp11)))
private theorem fact1855 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic33 _ _ _ fact1848 fact1854 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp11)))
private theorem fact1856 : ¬(Finite (sp11)) :=
  propLogic8 _ _ fact897 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1857 : ¬(Countable (sp11)) :=
  propLogic8 _ _ fact898 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1858 : FirstCountableTopology (sp11) :=
  propLogic2 _ _ fact899 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1859 : ¬(SecondCountableTopology (sp11)) :=
  propLogic8 _ _ fact900 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1860 : BaireSpace (sp11) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1861 : T0Space (sp11) :=
  propLogic2 _ _ fact902 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1862 : TopologyByExample.TDSpace (sp36) :=
  propLogic2 _ _ fact903 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1863 : TopologyByExample.PathPreconnectedSpace (sp36) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp66)))
private theorem fact1864 : PreconnectedSpace (sp36) :=
  propLogic6 _ _ fact1863 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp36)))
private theorem fact1865 : TopologyByExample.HasIsolatedPoint (sp36) :=
  propLogic5 _ («conditional_rule.closed-extension-isolated-point» (X := (sp66)))
private theorem fact1866 : PreconnectedSpace (sp66) :=
  propLogic5 _ («conditional_rule.open-extension-connected» (X := (sp84)))
private theorem fact1867 : ¬(TotallyDisconnectedSpace (sp84)) :=
  propLogic63 _ _ _ Shared01.fact38 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1868 : ¬(TopologyByExample.HasDispersionPoint (sp66)) :=
  propLogic162 _ _ fact1867 («conditional_rule.open-extension-dispersion-point» (X := (sp84)))
private theorem fact1869 : ¬(CompletelyNormalSpace (sp84)) :=
  propLogic63 _ _ _ Shared01.fact529 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1870 : ¬(CompletelyNormalSpace (sp66)) :=
  propLogic17 _ _ fact1869 («conditional_rule.open-extension-completely-normal» (X := (sp84)))
private theorem fact1871 : ¬(TopologyByExample.BiconnectedSpace (sp66)) :=
  propLogic164 _ _ _ _ fact905 fact1868 fact1870 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp66)) (h1 := h1) (h3 := h3))
private theorem fact1872 : ¬(TopologyByExample.BiconnectedSpace (sp36)) :=
  propLogic165 _ _ _ fact1866 fact1871 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp66)))
private theorem fact1873 : ¬(Subsingleton (sp36)) :=
  propLogic3 _ _ fact1872 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp36)))
private theorem fact1874 : ¬(T1Space (sp36)) :=
  propLogic7 _ _ _ _ fact1864 fact1865 fact1873 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp36)))
private theorem fact1875 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic8 _ _ fact909 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1876 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic1 _ _ fact1875 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp36)))
private theorem fact1877 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp66)) :=
  have _h4002 : Nonempty (sp84) := condition904
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp84)))
private theorem fact1878 : ¬(TopologyByExample.ArcConnectedSpace (sp36)) :=
  propLogic14 _ _ fact1877 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp66)))
private theorem fact1879 : ¬(T2Space (sp36)) :=
  propLogic38 _ _ _ fact1863 fact1878 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp36)))
private theorem fact1880 : TopologyByExample.DSpace (sp36) :=
  propLogic2 _ _ fact908 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1881 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic8 _ _ fact910 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1882 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic14 _ _ fact911 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1883 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic137 _ _ _ fact912 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1884 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic8 _ _ fact913 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1885 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic8 _ _ fact914 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1886 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic8 _ _ fact915 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1887 : CompactSpace (sp36) :=
  propLogic2 _ _ fact916 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1888 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic8 _ _ fact917 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1889 : ¬(PrespectralSpace (sp36)) :=
  propLogic8 _ _ fact918 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1890 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic2 _ _ fact919 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1891 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic8 _ _ fact920 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1892 : LocallyPathConnectedSpace (sp36) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp66)))
private theorem fact1893 : LocallyConnectedSpace (sp36) :=
  propLogic6 _ _ fact1892 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp36)))
private theorem fact1894 : LindelofSpace (sp66) :=
  propLogic5 _ («conditional_rule.open-extension-lindelof» (X := (sp84)))
private theorem fact1895 : LindelofSpace (sp36) :=
  propLogic2 _ _ fact1894 («conditional_rule.closed-extension-lindelof» (X := (sp66)))
private theorem fact1896 : ¬(HereditarilyLindelofSpace (sp84)) :=
  propLogic61 _ _ _ fact1357 («conditional_rule.sum-hereditarily-lindelof» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1897 : ¬(HereditarilyLindelofSpace (sp66)) :=
  propLogic17 _ _ fact1896 («conditional_rule.open-extension-hereditarily-lindelof» (X := (sp84)))
private theorem fact1898 : ¬(HereditarilyLindelofSpace (sp36)) :=
  propLogic8 _ _ fact1897 («conditional_rule.closed-extension-hereditarily-lindelof» (X := (sp66)))
private theorem fact1899 : ¬(PerfectlyNormalSpace (sp36)) :=
  propLogic11 _ _ _ fact1895 fact1898 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp36)))
private theorem fact1900 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic33 _ _ _ fact1893 fact1899 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp36)))
private theorem fact1901 : ¬(Finite (sp36)) :=
  propLogic8 _ _ fact922 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1902 : ¬(Countable (sp36)) :=
  propLogic8 _ _ fact923 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1903 : FirstCountableTopology (sp36) :=
  propLogic2 _ _ fact924 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1904 : ¬(SecondCountableTopology (sp36)) :=
  propLogic8 _ _ fact925 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1905 : BaireSpace (sp36) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1906 : T0Space (sp36) :=
  propLogic2 _ _ fact927 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1907 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic17 _ _ fact1719 («conditional_rule.open-extension-t-d» (X := (sp76)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1908 : Nonempty (sp76) := by
  have h4064 : Nonempty TopologyByExample.HalfDisc := condition483
  let : Nonempty TopologyByExample.HalfDisc := h4064
  have h4063 : Nonempty (sp76) := inferInstance
  exact h4063
private theorem fact1909 : ¬(T1Space (sp51)) :=
  have _h4065 : Nonempty (sp76) := condition1908
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp76)))
private theorem fact1910 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h4068 : Nonempty (sp76) := condition1908
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp76)))
private theorem fact1911 : ¬(T2Space (sp51)) :=
  have _h4071 : Nonempty (sp76) := condition1908
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp76)))
private theorem fact1912 : TopologyByExample.DSpace (sp51) :=
  propLogic21 _ _ fact1723 («conditional_rule.open-extension-d-space» (X := (sp76)))
private theorem fact1913 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic21 _ _ fact1724 («conditional_rule.open-extension-well-filtered» (X := (sp76)))
private theorem fact1914 : TopologyByExample.SoberSpace (sp51) :=
  propLogic21 _ _ fact1725 («conditional_rule.open-extension-sober» (X := (sp76)))
private theorem fact1915 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic17 _ _ fact1726 («conditional_rule.open-extension-alexandrov» (X := (sp76)))
private theorem fact1916 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic17 _ _ fact1727 («conditional_rule.open-extension-scott» (X := (sp76)))
private theorem fact1917 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic17 _ _ fact1728 («conditional_rule.open-extension-b-space» (X := (sp76)))
private theorem fact1918 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic17 _ _ fact1729 («conditional_rule.open-extension-c-space» (X := (sp76)))
private theorem fact1919 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic17 _ _ fact1730 («conditional_rule.open-extension-core-compact» (X := (sp76)))
private theorem fact1920 : CompactSpace (sp51) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp76)))
private theorem fact1921 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic17 _ _ fact1732 («conditional_rule.open-extension-locally-compact» (X := (sp76)))
private theorem fact1922 : ¬(PrespectralSpace (sp51)) :=
  propLogic17 _ _ fact1733 («conditional_rule.open-extension-compact-open-basis» (X := (sp76)))
private theorem fact1923 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic21 _ _ fact1734 («conditional_rule.open-extension-coherent» (X := (sp76)))
private theorem fact1924 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic17 _ _ fact1735 («conditional_rule.open-extension-noetherian» (X := (sp76)))
private theorem fact1925 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h4100 : Nonempty (sp76) := condition1908
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp76)))
private theorem fact1926 : ¬(Finite (sp51)) :=
  propLogic17 _ _ fact1737 («conditional_rule.open-extension-finite» (X := (sp76)))
private theorem fact1927 : ¬(Countable (sp51)) :=
  propLogic17 _ _ fact1738 («conditional_rule.open-extension-countable» (X := (sp76)))
private theorem fact1928 : FirstCountableTopology (sp51) :=
  propLogic21 _ _ fact1739 («conditional_rule.open-extension-first-countable» (X := (sp76)))
private theorem fact1929 : ¬(SecondCountableTopology (sp51)) :=
  propLogic17 _ _ fact1740 («conditional_rule.open-extension-second-countable» (X := (sp76)))
private theorem fact1930 : BaireSpace (sp51) :=
  propLogic21 _ _ fact1741 («conditional_rule.open-extension-baire» (X := (sp76)))
private theorem fact1931 : T0Space (sp51) :=
  propLogic21 _ _ fact1742 («conditional_rule.open-extension-t0» (X := (sp76)))
private theorem fact1932 : TopologyByExample.TDSpace (sp81) :=
  propLogic21 _ _ fact403 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1933 : ¬(T1Space (sp81)) :=
  have _h4117 : Nonempty TopologyByExample.HalfDisc := condition483
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1934 : ¬(TopologyByExample.KCSpace (sp81)) :=
  have _h4120 : Nonempty TopologyByExample.HalfDisc := condition483
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1935 : ¬(T2Space (sp81)) :=
  have _h4123 : Nonempty TopologyByExample.HalfDisc := condition483
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1936 : TopologyByExample.DSpace (sp81) :=
  propLogic21 _ _ fact474 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1937 : TopologyByExample.WellFilteredSpace (sp81) :=
  propLogic21 _ _ fact1276 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1938 : TopologyByExample.SoberSpace (sp81) :=
  propLogic21 _ _ fact418 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1939 : ¬(AlexandrovDiscrete (sp81)) :=
  propLogic17 _ _ fact396 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact1940 : ¬(TopologyByExample.ScottTopologySpace (sp81)) :=
  propLogic17 _ _ fact404 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1941 : ¬(TopologyByExample.BSpace (sp81)) :=
  propLogic17 _ _ fact412 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1942 : ¬(TopologyByExample.CSpace (sp81)) :=
  propLogic17 _ _ fact416 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1943 : ¬(TopologyByExample.CoreCompactSpace (sp81)) :=
  propLogic17 _ _ fact419 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1944 : CompactSpace (sp81) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1945 : ¬(LocallyCompactSpace (sp81)) :=
  propLogic17 _ _ fact415 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1946 : ¬(PrespectralSpace (sp81)) :=
  propLogic17 _ _ fact411 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1947 : TopologyByExample.CoherentSpace (sp81) :=
  propLogic21 _ _ fact747 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1948 : ¬(TopologicalSpace.NoetherianSpace (sp81)) :=
  propLogic17 _ _ fact427 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1949 : ¬(ZeroDimensionalSpace (sp81)) :=
  have _h4152 : Nonempty TopologyByExample.HalfDisc := condition483
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1950 : ¬(Finite (sp81)) :=
  propLogic17 _ _ fact430 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1951 : ¬(Countable (sp81)) :=
  propLogic17 _ _ fact434 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1952 : FirstCountableTopology (sp81) :=
  propLogic21 _ _ fact436 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1953 : ¬(SecondCountableTopology (sp81)) :=
  propLogic17 _ _ fact441 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1954 : BaireSpace (sp81) :=
  propLogic21 _ _ fact1220 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1955 : T0Space (sp81) :=
  propLogic21 _ _ fact444 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1956 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic17 _ _ fact928 («conditional_rule.closed-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1957 : Nonempty (sp58) := by
  have h4170 : Nonempty TopologyByExample.Helly.Space := condition675
  let : Nonempty TopologyByExample.Helly.Space := h4170
  have h4169 : Nonempty (sp58) := inferInstance
  exact h4169
private theorem fact1958 : ¬(T1Space (sp30)) :=
  have _h4171 : Nonempty (sp58) := condition1957
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1959 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h4174 : Nonempty (sp58) := condition1957
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1960 : ¬(T2Space (sp30)) :=
  have _h4177 : Nonempty (sp58) := condition1957
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1961 : TopologyByExample.DSpace (sp30) :=
  propLogic21 _ _ fact932 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1962 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic17 _ _ fact933 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1963 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic17 _ _ fact934 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1964 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic16 _ _ fact935 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1965 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic25 _ _ _ fact936 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1966 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic17 _ _ fact937 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1967 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic17 _ _ fact938 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1968 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic21 _ _ fact939 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1969 : CompactSpace (sp30) :=
  propLogic21 _ _ fact940 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1970 : LocallyCompactSpace (sp30) :=
  propLogic21 _ _ fact941 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1971 : ¬(PrespectralSpace (sp30)) :=
  propLogic17 _ _ fact942 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1972 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic21 _ _ fact944 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1973 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic17 _ _ fact945 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1974 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h4206 : Nonempty (sp58) := condition1957
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1975 : ¬(Finite (sp30)) :=
  propLogic17 _ _ fact947 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1976 : ¬(Countable (sp30)) :=
  propLogic17 _ _ fact948 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1977 : FirstCountableTopology (sp30) :=
  propLogic21 _ _ fact949 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1978 : ¬(SecondCountableTopology (sp30)) :=
  propLogic17 _ _ fact950 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1979 : BaireSpace (sp30) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1980 : T0Space (sp30) :=
  propLogic21 _ _ fact952 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1981 : TopologyByExample.TDSpace (sp62) :=
  propLogic21 _ _ fact953 («conditional_rule.closed-extension-t-d» (X := (sp83)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1982 : Nonempty (sp83) := by
  have h4224 : Nonempty TopologyByExample.Helly.Space := condition675
  let : Nonempty TopologyByExample.Helly.Space := h4224
  have h4223 : Nonempty (sp83) := inferInstance
  exact h4223
private theorem fact1983 : ¬(T1Space (sp62)) :=
  have _h4225 : Nonempty (sp83) := condition1982
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp83)))
private theorem fact1984 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h4228 : Nonempty (sp83) := condition1982
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp83)))
private theorem fact1985 : ¬(T2Space (sp62)) :=
  have _h4231 : Nonempty (sp83) := condition1982
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp83)))
private theorem fact1986 : TopologyByExample.DSpace (sp62) :=
  propLogic21 _ _ fact957 («conditional_rule.closed-extension-d-space» (X := (sp83)))
private theorem fact1987 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic17 _ _ fact958 («conditional_rule.closed-extension-well-filtered» (X := (sp83)))
private theorem fact1988 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic17 _ _ fact959 («conditional_rule.closed-extension-sober» (X := (sp83)))
private theorem fact1989 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic16 _ _ fact960 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp83)))
private theorem fact1990 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic25 _ _ _ fact961 («conditional_rule.closed-extension-scott» (X := (sp83)))
private theorem fact1991 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic17 _ _ fact962 («conditional_rule.closed-extension-b-space» (X := (sp83)))
private theorem fact1992 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic17 _ _ fact963 («conditional_rule.closed-extension-c-space» (X := (sp83)))
private theorem fact1993 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic21 _ _ fact964 («conditional_rule.closed-extension-core-compact» (X := (sp83)))
private theorem fact1994 : CompactSpace (sp62) :=
  propLogic21 _ _ fact965 («conditional_rule.closed-extension-compact» (X := (sp83)))
private theorem fact1995 : LocallyCompactSpace (sp62) :=
  propLogic21 _ _ fact966 («conditional_rule.closed-extension-locally-compact» (X := (sp83)))
private theorem fact1996 : ¬(PrespectralSpace (sp62)) :=
  propLogic17 _ _ fact967 («conditional_rule.closed-extension-compact-open-basis» (X := (sp83)))
private theorem fact1997 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic21 _ _ fact968 («conditional_rule.closed-extension-coherent» (X := (sp83)))
private theorem fact1998 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic17 _ _ fact969 («conditional_rule.closed-extension-noetherian» (X := (sp83)))
private theorem fact1999 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h4260 : Nonempty (sp83) := condition1982
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp83)))
private theorem fact2000 : ¬(Finite (sp62)) :=
  propLogic17 _ _ fact971 («conditional_rule.closed-extension-finite» (X := (sp83)))
private theorem fact2001 : ¬(Countable (sp62)) :=
  propLogic17 _ _ fact972 («conditional_rule.closed-extension-countable» (X := (sp83)))
private theorem fact2002 : FirstCountableTopology (sp62) :=
  propLogic21 _ _ fact973 («conditional_rule.closed-extension-first-countable» (X := (sp83)))
private theorem fact2003 : ¬(SecondCountableTopology (sp62)) :=
  propLogic17 _ _ fact974 («conditional_rule.closed-extension-second-countable» (X := (sp83)))
private theorem fact2004 : BaireSpace (sp62) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp83)))
private theorem fact2005 : T0Space (sp62) :=
  propLogic21 _ _ fact976 («conditional_rule.closed-extension-t0» (X := (sp83)))
private theorem fact2006 : ¬(TopologyByExample.TDSpace (sp75)) :=
  propLogic28 _ _ _ Shared03.fact233 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2007 : ¬(T1Space (sp75)) :=
  propLogic28 _ _ _ Shared03.fact1505 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2008 : ¬(TopologyByExample.KCSpace (sp75)) :=
  propLogic28 _ _ _ Shared03.fact1496 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2009 : ¬(T2Space (sp75)) :=
  propLogic28 _ _ _ Shared03.fact1507 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2010 : TopologyByExample.DSpace (sp75) :=
  propLogic81 _ _ _ Shared02.fact1501 Shared03.fact395 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2011 : TopologyByExample.WellFilteredSpace (sp75) :=
  propLogic81 _ _ _ fact1587 Shared02.fact938 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2012 : TopologyByExample.SoberSpace (sp75) :=
  propLogic81 _ _ _ fact1589 Shared02.fact937 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2013 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic26 _ _ _ Shared01.fact742 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2014 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic26 _ _ _ Shared01.fact765 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2015 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic26 _ _ _ Shared01.fact745 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2016 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic26 _ _ _ Shared01.fact744 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2017 : TopologyByExample.CoreCompactSpace (sp75) :=
  propLogic81 _ _ _ Shared02.fact1494 Shared03.fact191 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2018 : CompactSpace (sp75) :=
  propLogic81 _ _ _ Shared02.fact1487 Shared03.fact178 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2019 : LocallyCompactSpace (sp75) :=
  propLogic81 _ _ _ Shared02.fact1493 Shared03.fact190 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2020 : ¬(PrespectralSpace (sp75)) :=
  propLogic26 _ _ _ Shared01.fact754 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2021 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic81 _ _ _ fact943 Shared03.fact1463 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2022 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic26 _ _ _ Shared01.fact764 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2023 : ¬(ZeroDimensionalSpace (sp75)) :=
  propLogic26 _ _ _ Shared01.fact753 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2024 : ¬(Finite (sp75)) :=
  propLogic26 _ _ _ Shared01.fact761 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2025 : ¬(Countable (sp75)) :=
  propLogic26 _ _ _ Shared02.fact1498 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2026 : FirstCountableTopology (sp75) :=
  propLogic81 _ _ _ Shared02.fact1504 Shared03.fact405 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2027 : ¬(SecondCountableTopology (sp75)) :=
  propLogic26 _ _ _ Shared02.fact1507 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2028 : BaireSpace (sp75) :=
  propLogic81 _ _ _ fact1607 Shared01.fact832 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2029 : T0Space (sp75) :=
  propLogic81 _ _ _ Shared02.fact1512 Shared03.fact239 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2030 : ¬(TopologyByExample.TDSpace (sp74)) :=
  propLogic8 _ _ Shared00.fact603 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2031 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h4325 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h4325
private theorem fact2032 : ¬(T1Space (sp74)) :=
  have _h4326 : Nonempty TopologyByExample.HofmannLawsonSpace := condition2031
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2033 : ¬(TopologyByExample.KCSpace (sp74)) :=
  have _h4329 : Nonempty TopologyByExample.HofmannLawsonSpace := condition2031
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2034 : ¬(T2Space (sp74)) :=
  have _h4332 : Nonempty TopologyByExample.HofmannLawsonSpace := condition2031
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2035 : ¬(TopologyByExample.DSpace (sp74)) :=
  propLogic8 _ _ Shared00.fact597 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2036 : ¬(TopologyByExample.WellFilteredSpace (sp74)) :=
  propLogic8 _ _ Shared00.fact604 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2037 : ¬(TopologyByExample.SoberSpace (sp74)) :=
  propLogic8 _ _ Shared00.fact602 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2038 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic14 _ _ Shared00.fact589 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2039 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic137 _ _ _ Shared00.fact601 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2040 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic8 _ _ Shared00.fact592 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2041 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic8 _ _ Shared00.fact591 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2042 : TopologyByExample.CoreCompactSpace (sp74) :=
  propLogic2 _ _ Shared00.fact596 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2043 : ¬(CompactSpace (sp74)) :=
  propLogic8 _ _ Shared00.fact594 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2044 : ¬(LocallyCompactSpace (sp74)) :=
  propLogic8 _ _ Shared00.fact590 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2045 : ¬(PrespectralSpace (sp74)) :=
  propLogic8 _ _ Shared00.fact595 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2046 : TopologyByExample.CoherentSpace (sp74) :=
  propLogic2 _ _ Shared00.fact593 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2047 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic8 _ _ Shared00.fact600 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2048 : ¬(ZeroDimensionalSpace (sp74)) :=
  have _h4361 : Nonempty TopologyByExample.HofmannLawsonSpace := condition2031
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2049 : ¬(Finite (sp74)) :=
  propLogic8 _ _ Shared00.fact598 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2050 : ¬(Countable (sp74)) :=
  propLogic8 _ _ Shared00.fact588 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2051 : FirstCountableTopology (sp74) :=
  propLogic2 _ _ Shared00.fact599 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2052 : SecondCountableTopology (sp74) :=
  propLogic2 _ _ Shared00.fact587 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2053 : BaireSpace (sp74) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2054 : T0Space (sp74) :=
  propLogic2 _ _ Shared00.fact586 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2055 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic8 _ _ Shared00.fact766 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2056 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic8 _ _ Shared00.fact758 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2057 : ¬(T1Space (sp41)) :=
  propLogic3 _ _ fact2056 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp41)))
private theorem fact2058 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic8 _ _ Shared00.fact768 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2059 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic1 _ _ fact2058 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp41)))
private theorem fact2060 : TopologyByExample.PathPreconnectedSpace (sp41) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2061 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) :=
  have _h4390 : Nonempty TopologyByExample.HofmannLawsonSpace := condition2031
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2062 : ¬(TopologyByExample.ArcConnectedSpace (sp41)) :=
  propLogic14 _ _ fact2061 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2063 : ¬(T2Space (sp41)) :=
  propLogic38 _ _ _ fact2060 fact2062 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp41)))
private theorem fact2064 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic8 _ _ Shared00.fact765 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2065 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic14 _ _ Shared00.fact750 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2066 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic137 _ _ _ Shared00.fact763 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2067 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic8 _ _ Shared00.fact751 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2068 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic8 _ _ Shared00.fact752 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2069 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic2 _ _ Shared00.fact756 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2070 : CompactSpace (sp41) :=
  propLogic2 _ _ Shared00.fact754 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2071 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic8 _ _ Shared00.fact761 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2072 : ¬(PrespectralSpace (sp41)) :=
  propLogic8 _ _ Shared00.fact755 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2073 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic2 _ _ Shared00.fact753 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2074 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic8 _ _ Shared00.fact762 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2075 : PreconnectedSpace (sp41) :=
  propLogic6 _ _ fact2060 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp41)))
private theorem fact2076 : ¬(IndiscreteTopology (sp41)) :=
  propLogic1 _ _ fact2074 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp41)))
private theorem fact2077 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic33 _ _ _ fact2075 fact2076 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp41)))
private theorem fact2078 : ¬(Finite (sp41)) :=
  propLogic8 _ _ Shared00.fact759 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2079 : ¬(Countable (sp41)) :=
  propLogic8 _ _ Shared00.fact757 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2080 : FirstCountableTopology (sp41) :=
  propLogic2 _ _ Shared00.fact760 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2081 : SecondCountableTopology (sp41) :=
  propLogic2 _ _ Shared00.fact764 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2082 : BaireSpace (sp41) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2083 : T0Space (sp41) :=
  propLogic2 _ _ Shared00.fact767 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2084 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h4437 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h4438 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h4437
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h4438
  have h4436 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h4437
    let h_nonempty := h4438
    exact (inferInstance))
  exact h4436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2085 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h4440 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h4440
private theorem fact2086 : ¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4439 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2084
  have _h4441 : Nonempty TopologyByExample.TwoLimitSequence := condition2085
  propLogic26 _ _ _ Shared03.fact1009 («conditional_rule.product-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2087 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := by
  have h4444 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2084
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h4444
  have h4445 : Nonempty TopologyByExample.TwoLimitSequence := condition2085
  let : Nonempty TopologyByExample.TwoLimitSequence := h4445
  have h4443 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := inferInstance
  exact h4443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2088 : Nonempty TopologyByExample.Gao.Space := by
  have h4447 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h4447
private theorem fact2089 : ¬(TopologyByExample.TDSpace (sp39)) :=
  have _h4446 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2087
  have _h4448 : Nonempty TopologyByExample.Gao.Space := condition2088
  propLogic26 _ _ _ fact2086 («conditional_rule.product-t-d» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2090 : Countable TopologyByExample.Gao.Space := inferInstance
private theorem fact2091 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
private theorem fact2092 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact2091 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2093 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic33 _ _ _ fact2090 fact2092 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2094 : ¬(T1Space (sp39)) :=
  have _h4455 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2087
  have _h4456 : Nonempty TopologyByExample.Gao.Space := condition2088
  propLogic28 _ _ _ fact2093 («conditional_rule.product-t1» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2095 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact2096 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
private theorem fact2097 : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h4462 : Nonempty TopologyByExample.Gao.Space := condition2088
  propLogic1 _ _ fact2096 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
private theorem fact2098 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Gao.Space) :=
  propLogic11 _ _ _ fact2095 fact2097 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.Gao.Space)))
private theorem fact2099 : ¬(TopologyByExample.KCSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact2098 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact2100 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h4466 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2087
  have _h4467 : Nonempty TopologyByExample.Gao.Space := condition2088
  propLogic72 _ _ _ fact2099 («conditional_rule.product-kc-space-factors» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2101 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic10 _ _ fact2090 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2102 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic11 _ _ _ fact2101 fact2092 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2103 : ¬(T2Space (sp39)) :=
  have _h4474 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2087
  have _h4475 : Nonempty TopologyByExample.Gao.Space := condition2088
  propLogic28 _ _ _ fact2102 («conditional_rule.product-t2» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2104 : ¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4479 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2084
  have _h4480 : Nonempty TopologyByExample.TwoLimitSequence := condition2085
  propLogic26 _ _ _ Shared03.fact1005 («conditional_rule.product-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2105 : ¬(TopologyByExample.DSpace (sp39)) :=
  have _h4482 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2087
  have _h4483 : Nonempty TopologyByExample.Gao.Space := condition2088
  propLogic26 _ _ _ fact2104 («conditional_rule.product-d-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2106 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  have _h4486 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2087
  have _h4487 : Nonempty TopologyByExample.Gao.Space := condition2088
  propLogic73 _ _ _ _ _ fact2098 («conditional_rule.product-well-filtered-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2107 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact2108 : ¬(TopologyByExample.SoberSpace TopologyByExample.Gao.Space) :=
  propLogic38 _ _ _ fact2107 fact2097 (fun _ _ ↦ «conditional_rule.sober-hyperconnected-implies-baire» (X := (TopologyByExample.Gao.Space)))
private theorem fact2109 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  have _h4492 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2087
  have _h4493 : Nonempty TopologyByExample.Gao.Space := condition2088
  propLogic28 _ _ _ fact2108 («conditional_rule.product-sober» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2110 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
private theorem fact2111 : ¬(AlexandrovDiscrete TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact2110 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact2112 : ¬(AlexandrovDiscrete (sp39)) :=
  have _h4498 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2087
  have _h4499 : Nonempty TopologyByExample.Gao.Space := condition2088
  propLogic28 _ _ _ fact2111 («conditional_rule.product-alexandrov» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2113 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4503 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2084
  have _h4504 : Nonempty TopologyByExample.TwoLimitSequence := condition2085
  propLogic73 _ _ _ _ _ Shared02.fact234 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2114 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  have _h4506 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2087
  have _h4507 : Nonempty TopologyByExample.Gao.Space := condition2088
  propLogic29 _ _ _ _ _ fact2113 («conditional_rule.product-scott-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2115 : ¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4511 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2084
  have _h4512 : Nonempty TopologyByExample.TwoLimitSequence := condition2085
  propLogic26 _ _ _ Shared03.fact1004 («conditional_rule.product-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2116 : ¬(TopologyByExample.BSpace (sp39)) :=
  have _h4514 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2087
  have _h4515 : Nonempty TopologyByExample.Gao.Space := condition2088
  propLogic26 _ _ _ fact2115 («conditional_rule.product-b-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2117 : ¬(TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4519 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2084
  have _h4520 : Nonempty TopologyByExample.TwoLimitSequence := condition2085
  propLogic28 _ _ _ Shared02.fact188 («conditional_rule.product-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2118 : ¬(TopologyByExample.CSpace (sp39)) :=
  have _h4522 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2087
  have _h4523 : Nonempty TopologyByExample.Gao.Space := condition2088
  propLogic26 _ _ _ fact2117 («conditional_rule.product-c-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2119 : TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic19 _ _ _ Shared03.fact999 Shared03.fact1377 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2120 : TopologyByExample.CoreCompactSpace TopologyByExample.Gao.Space :=
  propLogic6 _ _ fact2095 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2121 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic19 _ _ _ fact2119 fact2120 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2122 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact2091 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2123 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact2122 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2124 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact2123 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2125 : ¬(CompactSpace (sp39)) :=
  have _h4538 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2087
  have _h4539 : Nonempty TopologyByExample.Gao.Space := condition2088
  propLogic28 _ _ _ fact2124 («conditional_rule.product-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2126 : LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic19 _ _ _ Shared03.fact998 Shared03.fact1376 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2127 : LocallyCompactSpace (sp39) :=
  propLogic19 _ _ _ fact2126 fact2095 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2128 : ¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4547 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2084
  have _h4548 : Nonempty TopologyByExample.TwoLimitSequence := condition2085
  propLogic26 _ _ _ Shared03.fact1003 («conditional_rule.product-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2129 : ¬(PrespectralSpace (sp39)) :=
  have _h4550 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2087
  have _h4551 : Nonempty TopologyByExample.Gao.Space := condition2088
  propLogic26 _ _ _ fact2128 («conditional_rule.product-compact-open-basis» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2130 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4555 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2084
  have _h4556 : Nonempty TopologyByExample.TwoLimitSequence := condition2085
  propLogic68 _ _ _ _ _ Shared02.fact195 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2131 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  have _h4558 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2087
  have _h4559 : Nonempty TopologyByExample.Gao.Space := condition2088
  propLogic62 _ _ _ _ _ fact2130 («conditional_rule.product-coherent-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2132 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact2124 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2133 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  have _h4564 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2087
  have _h4565 : Nonempty TopologyByExample.Gao.Space := condition2088
  propLogic28 _ _ _ fact2132 («conditional_rule.product-noetherian» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2134 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic10 _ _ fact2107 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact2135 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic33 _ _ _ fact2134 fact2110 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact2136 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h4572 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2087
  have _h4573 : Nonempty TopologyByExample.Gao.Space := condition2088
  propLogic28 _ _ _ fact2135 («conditional_rule.product-zero-dimensional» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2137 : ¬(Finite TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact2111 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Gao.Space)))
private theorem fact2138 : ¬(Finite (sp39)) :=
  have _h4578 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2087
  have _h4579 : Nonempty TopologyByExample.Gao.Space := condition2088
  propLogic28 _ _ _ fact2137 («conditional_rule.product-finite» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2139 : Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic19 _ _ _ Shared03.fact1001 Shared03.fact1388 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2140 : Countable (sp39) :=
  propLogic19 _ _ _ fact2139 fact2090 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2141 : FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic19 _ _ _ Shared03.fact1322 Shared03.fact1785 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2142 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
private theorem fact2143 : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogic6 _ _ fact2142 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
private theorem fact2144 : FirstCountableTopology (sp39) :=
  propLogic19 _ _ _ fact2141 fact2143 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2145 : SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic19 _ _ _ Shared03.fact1321 Shared03.fact1387 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2146 : SecondCountableTopology (sp39) :=
  propLogic19 _ _ _ fact2145 fact2142 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2147 : ¬(BaireSpace (sp39)) :=
  have _h4596 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2087
  have _h4597 : Nonempty TopologyByExample.Gao.Space := condition2088
  propLogic76 _ _ _ _ _ _ _ fact2097 («conditional_rule.product-baire-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2148 : T0Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic19 _ _ _ Shared03.fact1011 Shared03.fact1407 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2149 : T0Space TopologyByExample.Gao.Space := inferInstance
private theorem fact2150 : T0Space (sp39) :=
  propLogic19 _ _ _ fact2148 fact2149 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2151 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic26 _ _ _ fact2089 («conditional_rule.sum-t-d» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2152 : ¬(T1Space (sp13)) :=
  propLogic26 _ _ _ fact2094 («conditional_rule.sum-t1» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2153 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic28 _ _ _ Shared02.fact515 («conditional_rule.sum-kc-space» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2154 : ¬(T2Space (sp13)) :=
  propLogic28 _ _ _ Shared02.fact521 («conditional_rule.sum-t2» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2155 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic26 _ _ _ fact2105 («conditional_rule.sum-d-space» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2156 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic28 _ _ _ Shared03.fact799 («conditional_rule.sum-well-filtered» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2157 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic28 _ _ _ Shared03.fact499 («conditional_rule.sum-sober» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2158 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic28 _ _ _ Shared02.fact491 («conditional_rule.sum-alexandrov» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2159 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic28 _ _ _ Shared02.fact517 («conditional_rule.sum-scott» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2160 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic28 _ _ _ Shared02.fact494 («conditional_rule.sum-b-space» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2161 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic28 _ _ _ Shared02.fact493 («conditional_rule.sum-c-space» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2162 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic81 _ _ _ fact2121 Shared03.fact465 («conditional_rule.sum-core-compact» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2163 : ¬(CompactSpace (sp13)) :=
  propLogic28 _ _ _ Shared03.fact493 («conditional_rule.sum-compact» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2164 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic28 _ _ _ Shared03.fact469 («conditional_rule.sum-locally-compact» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2165 : ¬(PrespectralSpace (sp13)) :=
  propLogic28 _ _ _ Shared03.fact473 («conditional_rule.sum-compact-open-basis» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2166 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic28 _ _ _ Shared03.fact470 («conditional_rule.sum-coherent» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2167 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic28 _ _ _ Shared02.fact516 («conditional_rule.sum-noetherian» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2168 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic28 _ _ _ Shared02.fact523 («conditional_rule.sum-zero-dimensional» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2169 : ¬(Finite (sp13)) :=
  propLogic28 _ _ _ Shared03.fact494 («conditional_rule.sum-finite» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2170 : Countable (sp13) :=
  propLogic81 _ _ _ fact2140 Shared03.fact486 («conditional_rule.sum-countable» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2171 : FirstCountableTopology (sp13) :=
  propLogic81 _ _ _ fact2144 Shared03.fact464 («conditional_rule.sum-first-countable» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2172 : SecondCountableTopology (sp13) :=
  propLogic81 _ _ _ fact2146 Shared03.fact463 («conditional_rule.sum-second-countable» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2173 : ¬(BaireSpace (sp13)) :=
  propLogic28 _ _ _ Shared02.fact501 («conditional_rule.sum-baire» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2174 : T0Space (sp13) :=
  propLogic81 _ _ _ fact2150 Shared03.fact501 («conditional_rule.sum-t0» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2175 : T1Space (sp16) :=
  propLogic21 _ _ fact274 («conditional_rule.alexandroff-duplicate-t1» (X := (sp49)))
private theorem fact2176 : TopologyByExample.TDSpace (sp16) :=
  propLogic6 _ _ fact2175 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp16)))
private theorem fact2177 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic17 _ _ fact275 («conditional_rule.alexandroff-duplicate-kc-space» (X := (sp49)))
private theorem fact2178 : ¬(T2Space (sp16)) :=
  propLogic17 _ _ fact276 («conditional_rule.alexandroff-duplicate-t2» (X := (sp49)))
private theorem fact2179 : TopologyByExample.DSpace (sp16) :=
  propLogic6 _ _ fact2175 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp16)))
private theorem fact2180 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic21 _ _ fact278 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (sp49)))
private theorem fact2181 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic16 _ _ fact279 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (sp49)))
private theorem fact2182 : ¬(FirstCountableTopology (sp16)) :=
  propLogic147 _ _ _ fact293 («conditional_rule.alexandroff-duplicate-first-countable» (X := (sp49)))
private theorem fact2183 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic1 _ _ fact2182 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp16)))
private theorem fact2184 : Countable (sp16) :=
  propLogic21 _ _ fact292 («conditional_rule.alexandroff-duplicate-countable» (X := (sp49)))
private theorem fact2185 : ¬(SequentialSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact735 («conditional_rule.sum-sequential» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact2186 : ¬(SequentialSpace (sp16)) :=
  propLogic17 _ _ fact2185 («conditional_rule.alexandroff-duplicate-sequential» (X := (sp49)))
private theorem fact2187 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic22 _ _ _ fact2184 fact2186 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (sp16)))
private theorem fact2188 : ¬(PrespectralSpace (sp16)) :=
  propLogic17 _ _ fact287 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (sp49)))
private theorem fact2189 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic1 _ _ fact2188 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp16)))
private theorem fact2190 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic17 _ _ fact286 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (sp49)))
private theorem fact2191 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic1 _ _ fact2190 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp16)))
private theorem fact2192 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic17 _ _ fact284 («conditional_rule.alexandroff-duplicate-core-compact» (X := (sp49)))
private theorem fact2193 : ¬(CompactSpace (sp16)) :=
  propLogic17 _ _ fact285 («conditional_rule.alexandroff-duplicate-compact» (X := (sp49)))
private theorem fact2194 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic16 _ _ fact288 («conditional_rule.alexandroff-duplicate-coherent» (X := (sp49)))
private theorem fact2195 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic3 _ _ fact2193 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (sp16)))
private theorem fact2196 : ¬(CompletelyRegularSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact726 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact2197 : ¬(CompletelyRegularSpace (sp16)) :=
  propLogic17 _ _ fact2196 («conditional_rule.alexandroff-duplicate-completely-regular» (X := (sp49)))
private theorem fact2198 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic3 _ _ fact2197 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp16)))
private theorem fact2199 : ¬(Finite (sp16)) :=
  propLogic17 _ _ fact291 («conditional_rule.alexandroff-duplicate-finite» (X := (sp49)))
private theorem fact2200 : ¬(SecondCountableTopology (sp16)) :=
  propLogic3 _ _ fact2182 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp16)))
private theorem fact2201 : BaireSpace (sp16) :=
  propLogic5 _ («conditional_rule.alexandroff-duplicate-baire» (X := (sp49)))
private theorem fact2202 : T0Space (sp16) :=
  propLogic21 _ _ fact296 («conditional_rule.alexandroff-duplicate-t0» (X := (sp49)))
private theorem fact2203 : TopologyByExample.ScottTopologySpace TopologyByExample.HeDcpo := inferInstance
private theorem fact2204 : ¬(FirstCountableTopology TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_firstCountableTopology
private theorem fact2205 : ¬(AlexandrovDiscrete TopologyByExample.HeDcpo) :=
  propLogic1 _ _ fact2204 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2206 : ¬(TopologyByExample.TDSpace TopologyByExample.HeDcpo) :=
  propLogic38 _ _ _ fact2203 fact2205 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.HeDcpo)))
private theorem fact2207 : ¬(T1Space TopologyByExample.HeDcpo) :=
  propLogic3 _ _ fact2206 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.HeDcpo)))
private theorem fact2208 : ¬(TopologyByExample.CoherentSpace TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_coherentSpace
private theorem fact2209 : ¬(TopologyByExample.KCSpace TopologyByExample.HeDcpo) :=
  propLogic3 _ _ fact2208 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.HeDcpo)))
private theorem fact2210 : ¬(TopologyByExample.SoberSpace TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_soberSpace
private theorem fact2211 : ¬(T2Space TopologyByExample.HeDcpo) :=
  propLogic3 _ _ fact2210 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.HeDcpo)))
private theorem fact2212 : TopologyByExample.DSpace TopologyByExample.HeDcpo := inferInstance
private theorem fact2213 : LocallyCompactSpace TopologyByExample.HeDcpo := inferInstance
private theorem fact2214 : ¬(BaireSpace TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_baireSpace
private theorem fact2215 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.HeDcpo) :=
  propLogic11 _ _ _ fact2213 fact2214 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.HeDcpo)))
private theorem fact2216 : ¬(TopologyByExample.CSpace TopologyByExample.HeDcpo) :=
  propLogic31 _ _ _ fact2212 fact2210 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.HeDcpo)))
private theorem fact2217 : ¬(TopologyByExample.BSpace TopologyByExample.HeDcpo) :=
  propLogic1 _ _ fact2216 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2218 : TopologyByExample.CoreCompactSpace TopologyByExample.HeDcpo :=
  propLogic6 _ _ fact2213 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2219 : ¬(CompactSpace TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_compactSpace
private theorem fact2220 : ¬(PrespectralSpace TopologyByExample.HeDcpo) :=
  propLogic145 _ _ _ _ fact2203 fact2212 fact2210 (fun _ _ _ ↦ «conditional_rule.compact-open-basis-scott-d-space-implies-sober» (X := (TopologyByExample.HeDcpo)))
private theorem fact2221 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HeDcpo) :=
  propLogic3 _ _ fact2219 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2222 : PreirreducibleSpace TopologyByExample.HeDcpo := inferInstance
private theorem fact2223 : LocallyConnectedSpace TopologyByExample.HeDcpo :=
  propLogic10 _ _ fact2222 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.HeDcpo)))
private theorem fact2224 : ¬(ZeroDimensionalSpace TopologyByExample.HeDcpo) :=
  propLogic11 _ _ _ fact2223 fact2205 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.HeDcpo)))
private theorem fact2225 : ¬(Finite TopologyByExample.HeDcpo) :=
  propLogic3 _ _ fact2219 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2226 : ¬(SecondCountableTopology TopologyByExample.HeDcpo) :=
  propLogic3 _ _ fact2204 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2227 : ¬(Countable TopologyByExample.HeDcpo) :=
  propLogic166 _ _ _ _ fact2218 fact2203 fact2226 (fun _ _ _ ↦ «conditional_rule.countable-core-compact-scott-implies-second-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2228 : T0Space TopologyByExample.HeDcpo :=
  propLogic10 _ _ fact2212 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.HeDcpo)))
private theorem fact2229 : ¬(TopologyByExample.TDSpace (sp82)) :=
  propLogic17 _ _ fact2206 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HeDcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2230 : Nonempty TopologyByExample.HeDcpo := by
  have h4744 : Nonempty TopologyByExample.HeDcpo := inferInstance
  exact h4744
private theorem fact2231 : ¬(T1Space (sp82)) :=
  have _h4745 : Nonempty TopologyByExample.HeDcpo := condition2230
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HeDcpo)))
private theorem fact2232 : ¬(TopologyByExample.KCSpace (sp82)) :=
  have _h4748 : Nonempty TopologyByExample.HeDcpo := condition2230
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2233 : ¬(T2Space (sp82)) :=
  have _h4751 : Nonempty TopologyByExample.HeDcpo := condition2230
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HeDcpo)))
private theorem fact2234 : TopologyByExample.DSpace (sp82) :=
  propLogic21 _ _ fact2212 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2235 : ¬(TopologyByExample.WellFilteredSpace (sp82)) :=
  propLogic17 _ _ fact2215 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HeDcpo)))
private theorem fact2236 : ¬(TopologyByExample.SoberSpace (sp82)) :=
  propLogic17 _ _ fact2210 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HeDcpo)))
private theorem fact2237 : ¬(AlexandrovDiscrete (sp82)) :=
  propLogic17 _ _ fact2205 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HeDcpo)))
private theorem fact2238 : TopologyByExample.ScottTopologySpace (sp82) :=
  propLogic21 _ _ fact2203 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HeDcpo)))
private theorem fact2239 : ¬(TopologyByExample.BSpace (sp82)) :=
  propLogic17 _ _ fact2217 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2240 : ¬(TopologyByExample.CSpace (sp82)) :=
  propLogic17 _ _ fact2216 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2241 : TopologyByExample.CoreCompactSpace (sp82) :=
  propLogic21 _ _ fact2218 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2242 : CompactSpace (sp82) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2243 : LocallyCompactSpace (sp82) :=
  propLogic21 _ _ fact2213 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2244 : ¬(PrespectralSpace (sp82)) :=
  propLogic17 _ _ fact2220 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HeDcpo)))
private theorem fact2245 : ¬(TopologyByExample.CoherentSpace (sp82)) :=
  propLogic17 _ _ fact2208 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HeDcpo)))
private theorem fact2246 : ¬(TopologicalSpace.NoetherianSpace (sp82)) :=
  propLogic17 _ _ fact2221 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HeDcpo)))
private theorem fact2247 : ¬(ZeroDimensionalSpace (sp82)) :=
  have _h4780 : Nonempty TopologyByExample.HeDcpo := condition2230
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HeDcpo)))
private theorem fact2248 : ¬(Finite (sp82)) :=
  propLogic17 _ _ fact2225 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HeDcpo)))
private theorem fact2249 : ¬(Countable (sp82)) :=
  propLogic17 _ _ fact2227 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2250 : ¬(FirstCountableTopology (sp82)) :=
  propLogic17 _ _ fact2204 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2251 : ¬(SecondCountableTopology (sp82)) :=
  propLogic17 _ _ fact2226 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2252 : ¬(BaireSpace (sp82)) :=
  propLogic17 _ _ fact2214 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HeDcpo)))
private theorem fact2253 : T0Space (sp82) :=
  propLogic21 _ _ fact2228 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HeDcpo)))
private theorem fact2254 : ¬(TopologyByExample.TDSpace (sp80)) :=
  propLogic8 _ _ fact2206 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HeDcpo)))
private theorem fact2255 : ¬(T1Space (sp80)) :=
  have _h4797 : Nonempty TopologyByExample.HeDcpo := condition2230
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HeDcpo)))
private theorem fact2256 : ¬(TopologyByExample.KCSpace (sp80)) :=
  have _h4800 : Nonempty TopologyByExample.HeDcpo := condition2230
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2257 : ¬(T2Space (sp80)) :=
  have _h4803 : Nonempty TopologyByExample.HeDcpo := condition2230
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HeDcpo)))
private theorem fact2258 : TopologyByExample.DSpace (sp80) :=
  propLogic2 _ _ fact2212 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2259 : ¬(TopologyByExample.WellFilteredSpace (sp80)) :=
  propLogic8 _ _ fact2215 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HeDcpo)))
private theorem fact2260 : ¬(TopologyByExample.SoberSpace (sp80)) :=
  propLogic8 _ _ fact2210 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HeDcpo)))
private theorem fact2261 : ¬(AlexandrovDiscrete (sp80)) :=
  propLogic14 _ _ fact2205 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HeDcpo)))
private theorem fact2262 : TopologyByExample.ScottTopologySpace (sp80) :=
  propLogic99 _ _ _ fact2203 fact2212 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HeDcpo)))
private theorem fact2263 : ¬(TopologyByExample.BSpace (sp80)) :=
  propLogic8 _ _ fact2217 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2264 : ¬(TopologyByExample.CSpace (sp80)) :=
  propLogic8 _ _ fact2216 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2265 : TopologyByExample.CoreCompactSpace (sp80) :=
  propLogic2 _ _ fact2218 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2266 : ¬(CompactSpace (sp80)) :=
  propLogic8 _ _ fact2219 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2267 : LocallyCompactSpace (sp80) :=
  propLogic2 _ _ fact2213 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2268 : ¬(PrespectralSpace (sp80)) :=
  propLogic8 _ _ fact2220 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HeDcpo)))
private theorem fact2269 : ¬(TopologyByExample.CoherentSpace (sp80)) :=
  propLogic8 _ _ fact2208 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HeDcpo)))
private theorem fact2270 : ¬(TopologicalSpace.NoetherianSpace (sp80)) :=
  propLogic8 _ _ fact2221 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HeDcpo)))
private theorem fact2271 : ¬(ZeroDimensionalSpace (sp80)) :=
  have _h4832 : Nonempty TopologyByExample.HeDcpo := condition2230
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HeDcpo)))
private theorem fact2272 : ¬(Finite (sp80)) :=
  propLogic8 _ _ fact2225 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HeDcpo)))
private theorem fact2273 : ¬(Countable (sp80)) :=
  propLogic8 _ _ fact2227 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2274 : ¬(FirstCountableTopology (sp80)) :=
  propLogic8 _ _ fact2204 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2275 : ¬(SecondCountableTopology (sp80)) :=
  propLogic8 _ _ fact2226 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2276 : BaireSpace (sp80) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HeDcpo)))
private theorem fact2277 : T0Space (sp80) :=
  propLogic2 _ _ fact2228 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HeDcpo)))
private theorem fact2278 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic17 _ _ fact2254 («conditional_rule.open-extension-t-d» (X := (sp80)))
private theorem fact2279 : ¬(T1Space (sp60)) :=
  propLogic3 _ _ fact2278 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp60)))
private theorem fact2280 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  propLogic17 _ _ fact2269 («conditional_rule.open-extension-coherent» (X := (sp80)))
private theorem fact2281 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic3 _ _ fact2280 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp60)))
private theorem fact2282 : LocallyPathConnectedSpace (sp80) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.HeDcpo)))
private theorem fact2283 : LocallyPathConnectedSpace (sp60) :=
  propLogic21 _ _ fact2282 («conditional_rule.open-extension-locally-path-connected» (X := (sp80)))
private theorem fact2284 : ¬(TopologyByExample.LocallyArcConnectedSpace (sp80)) :=
  have _h4861 : Nonempty TopologyByExample.HeDcpo := condition2230
  propLogic24 _ («conditional_rule.closed-extension-not-locally-arc-connected» (X := (TopologyByExample.HeDcpo)))
private theorem fact2285 : ¬(TopologyByExample.LocallyArcConnectedSpace (sp60)) :=
  propLogic167 _ _ _ fact2284 («conditional_rule.open-extension-locally-arc-connected» (X := (sp80)))
private theorem fact2286 : ¬(T2Space (sp60)) :=
  propLogic38 _ _ _ fact2283 fact2285 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (sp60)))
private theorem fact2287 : TopologyByExample.DSpace (sp60) :=
  propLogic21 _ _ fact2258 («conditional_rule.open-extension-d-space» (X := (sp80)))
private theorem fact2288 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic17 _ _ fact2259 («conditional_rule.open-extension-well-filtered» (X := (sp80)))
private theorem fact2289 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic17 _ _ fact2260 («conditional_rule.open-extension-sober» (X := (sp80)))
private theorem fact2290 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic17 _ _ fact2261 («conditional_rule.open-extension-alexandrov» (X := (sp80)))
private theorem fact2291 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic21 _ _ fact2262 («conditional_rule.open-extension-scott» (X := (sp80)))
private theorem fact2292 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic17 _ _ fact2263 («conditional_rule.open-extension-b-space» (X := (sp80)))
private theorem fact2293 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic17 _ _ fact2264 («conditional_rule.open-extension-c-space» (X := (sp80)))
private theorem fact2294 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic21 _ _ fact2265 («conditional_rule.open-extension-core-compact» (X := (sp80)))
private theorem fact2295 : CompactSpace (sp60) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp80)))
private theorem fact2296 : LocallyCompactSpace (sp60) :=
  propLogic21 _ _ fact2267 («conditional_rule.open-extension-locally-compact» (X := (sp80)))
private theorem fact2297 : ¬(PrespectralSpace (sp60)) :=
  propLogic17 _ _ fact2268 («conditional_rule.open-extension-compact-open-basis» (X := (sp80)))
private theorem fact2298 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic17 _ _ fact2270 («conditional_rule.open-extension-noetherian» (X := (sp80)))
private theorem fact2299 : LocallyConnectedSpace (sp80) :=
  propLogic6 _ _ fact2282 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp80)))
private theorem fact2300 : LocallyConnectedSpace (sp60) :=
  propLogic21 _ _ fact2299 («conditional_rule.open-extension-locally-connected» (X := (sp80)))
private theorem fact2301 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic11 _ _ _ fact2300 fact2290 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (sp60)))
private theorem fact2302 : ¬(Finite (sp60)) :=
  propLogic17 _ _ fact2272 («conditional_rule.open-extension-finite» (X := (sp80)))
private theorem fact2303 : ¬(Countable (sp60)) :=
  propLogic17 _ _ fact2273 («conditional_rule.open-extension-countable» (X := (sp80)))
private theorem fact2304 : ¬(FirstCountableTopology (sp60)) :=
  propLogic17 _ _ fact2274 («conditional_rule.open-extension-first-countable» (X := (sp80)))
private theorem fact2305 : ¬(SecondCountableTopology (sp60)) :=
  propLogic17 _ _ fact2275 («conditional_rule.open-extension-second-countable» (X := (sp80)))
private theorem fact2306 : BaireSpace (sp60) :=
  propLogic21 _ _ fact2276 («conditional_rule.open-extension-baire» (X := (sp80)))
private theorem fact2307 : T0Space (sp60) :=
  propLogic21 _ _ fact2277 («conditional_rule.open-extension-t0» (X := (sp80)))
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
theorem witness19 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) := ⟨fact48, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4144 : Nat).testBit i.val) :=
  Core.mk_realises 4144 (dec_false fact48) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_true fact54) (dec_true fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact73, realises19⟩
-- 10001100000010000000000: open-extension(sum(telophase, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact74, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4145 : Nat).testBit i.val) :=
  Core.mk_realises 4145 (dec_true fact74) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_true fact80) (dec_true fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_true fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4145 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact99, realises20⟩
-- 00001100000000010000000: sum(spec-reals, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (32816 : Nat).testBit i.val) :=
  Core.mk_realises 32816 (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_true fact104) (dec_true fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_true fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact123, realises64⟩
-- 10001100000000010000000: sum(plane, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (32817 : Nat).testBit i.val) :=
  Core.mk_realises 32817 (dec_true fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_true fact128) (dec_true fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_true fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32817 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact147, realises65⟩
-- 11101100000000010000000: sum(plane, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (32823 : Nat).testBit i.val) :=
  Core.mk_realises 32823 (dec_true fact148) (dec_true fact149) (dec_true fact150) (dec_false fact151) (dec_true fact152) (dec_true fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_true fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32823 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact171, realises67⟩
-- 00001100000010010000000: open-extension(sum(spec-reals, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact172, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (36912 : Nat).testBit i.val) :=
  Core.mk_realises 36912 (dec_false fact172) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_true fact178) (dec_true fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_true fact186) (dec_false fact187) (dec_false fact188) (dec_true fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196)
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
theorem witness149 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact297, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (528432 : Nat).testBit i.val) :=
  Core.mk_realises 528432 (dec_false fact297) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_true fact302) (dec_true fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_true fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact321, realises149⟩
-- 10001100000010000001000: open-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact322, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (528433 : Nat).testBit i.val) :=
  Core.mk_realises 528433 (dec_true fact322) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_true fact328) (dec_true fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_true fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_true fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact347, realises150⟩
-- 00001100000000010001000: sum(nat-top-scott, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared02.fact1697, fact348, fact349, fact350, Shared02.fact1689, Shared02.fact1699, Shared02.fact1696, Shared02.fact1680, Shared02.fact1694, Shared02.fact1681, Shared02.fact1682, Shared02.fact1687, Shared02.fact1685, Shared02.fact1692, Shared02.fact1686, Shared02.fact1684, Shared02.fact1693, fact351, Shared02.fact1690, Shared02.fact1688, Shared02.fact1691, Shared02.fact1695, fact352⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557104 : Nat).testBit i.val) :=
  Core.mk_realises 557104 (dec_false Shared02.fact1697) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_true Shared02.fact1689) (dec_true Shared02.fact1699) (dec_false Shared02.fact1696) (dec_false Shared02.fact1680) (dec_false Shared02.fact1694) (dec_false Shared02.fact1681) (dec_false Shared02.fact1682) (dec_false Shared02.fact1687) (dec_false Shared02.fact1685) (dec_false Shared02.fact1692) (dec_false Shared02.fact1686) (dec_true Shared02.fact1684) (dec_false Shared02.fact1693) (dec_false fact351) (dec_false Shared02.fact1690) (dec_true Shared02.fact1688) (dec_false Shared02.fact1691) (dec_false Shared02.fact1695) (dec_false fact352)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557104 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared02.fact1698, realises171⟩
-- 10001100000000010001000: sum(rationals, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (557105 : Nat).testBit i.val) :=
  Core.mk_realises 557105 (dec_true fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_true fact357) (dec_true fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_true fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_true fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557105 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact376, realises172⟩
-- 00001100000010010001000: open-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨Shared01.fact1015, fact379, fact380, fact381, Shared01.fact989, Shared01.fact1020, Shared01.fact1013, Shared01.fact963, Shared01.fact1007, Shared01.fact968, Shared01.fact970, Shared01.fact983, Shared01.fact976, Shared01.fact1000, Shared01.fact979, Shared01.fact975, Shared01.fact1003, fact382, Shared01.fact993, Shared01.fact986, Shared01.fact998, Shared01.fact1010, fact383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (561200 : Nat).testBit i.val) :=
  Core.mk_realises 561200 (dec_false Shared01.fact1015) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true Shared01.fact989) (dec_true Shared01.fact1020) (dec_false Shared01.fact1013) (dec_false Shared01.fact963) (dec_false Shared01.fact1007) (dec_false Shared01.fact968) (dec_false Shared01.fact970) (dec_false Shared01.fact983) (dec_true Shared01.fact976) (dec_false Shared01.fact1000) (dec_false Shared01.fact979) (dec_true Shared01.fact975) (dec_false Shared01.fact1003) (dec_false fact382) (dec_false Shared01.fact993) (dec_true Shared01.fact986) (dec_false Shared01.fact998) (dec_false Shared01.fact1010) (dec_false fact383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, Shared01.fact1018, realises187⟩
-- 00000000000000000000100: sum(half-disc, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact397, fact405, fact413, fact417, fact420, fact423, fact424, fact425, fact426, fact428, fact429, fact431, fact435, fact437, fact442, fact443⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  Core.mk_realises 1048576 (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact397) (dec_false fact405) (dec_false fact413) (dec_false fact417) (dec_false fact420) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact428) (dec_false fact429) (dec_false fact431) (dec_false fact435) (dec_true fact437) (dec_false fact442) (dec_false fact443)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact445, realises211⟩
-- 10000000000000000000100: sum(half-disc, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  Core.mk_realises 1048577 (dec_true fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_true fact466) (dec_false fact467) (dec_false fact468)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact469, realises212⟩
-- 00001000000000000000100: sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (¬(TopologyByExample.TDSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact470, fact471, fact472, fact473, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact486, fact488, fact490, fact492, fact494, fact496, fact497, fact498, fact500, fact502, fact504, fact505⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  Core.mk_realises 1048592 (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_true fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact486) (dec_false fact488) (dec_false fact490) (dec_false fact492) (dec_false fact494) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact500) (dec_true fact502) (dec_false fact504) (dec_false fact505)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact507, realises213⟩
-- 10001000000000000000100: sum(half-disc, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  Core.mk_realises 1048593 (dec_true fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_true fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_true fact528) (dec_false fact529) (dec_false fact530)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact531, realises214⟩
-- 11001000000000000000100: sum(half-disc, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  Core.mk_realises 1048595 (dec_true fact532) (dec_true fact533) (dec_false fact534) (dec_false fact535) (dec_true fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_true fact552) (dec_false fact553) (dec_false fact554)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact555, realises215⟩
-- 00000000000010000000100: open-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness220 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact556, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises220 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  Core.mk_realises 1052672 (dec_false fact556) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_true fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_true fact577) (dec_false fact578) (dec_false fact579)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact580, realises220⟩
-- 10000000000010000000100: open-extension(sum(half-disc, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness221 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact581, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises221 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  Core.mk_realises 1052673 (dec_true fact581) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_true fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_true fact602) (dec_false fact603) (dec_false fact604)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact605, realises221⟩
-- 00001000000010000000100: open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness222 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact606, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises222 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  Core.mk_realises 1052688 (dec_false fact606) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_true fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_true fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_true fact628) (dec_false fact629) (dec_false fact630)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact631, realises222⟩
-- 10001000000010000000100: open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness223 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact632, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises223 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  Core.mk_realises 1052689 (dec_true fact632) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_true fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_true fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_true fact653) (dec_false fact654) (dec_false fact655)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact656, realises223⟩
-- 00001000000111000000100: sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness237 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact657, fact658, fact659, fact660, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact670, fact672, fact674, fact677, fact679, fact681, fact682, fact683, fact685, fact687, fact689, fact690⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises237 : Core.studyRow (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  Core.mk_realises 1062928 (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_true fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_true fact670) (dec_true fact672) (dec_true fact674) (dec_false fact677) (dec_false fact679) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact685) (dec_true fact687) (dec_false fact689) (dec_false fact690)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow237 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact692, realises237⟩
-- 10001000000111000000100: sum(helly-space, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness238 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises238 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  Core.mk_realises 1062929 (dec_true fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_true fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_true fact704) (dec_true fact705) (dec_true fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_true fact713) (dec_false fact714) (dec_false fact715)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow238 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact716, realises238⟩
-- 11001000000111000000100: sum(helly-space, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness239 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨Shared02.fact1511, Shared02.fact1516, fact717, fact718, Shared02.fact1503, fact719, fact720, fact721, fact722, fact723, fact724, Shared02.fact1496, Shared02.fact1489, fact725, fact726, fact727, fact728, fact729, fact730, Shared02.fact1499, Shared02.fact1506, Shared02.fact1508, fact731⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises239 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  Core.mk_realises 1062931 (dec_true Shared02.fact1511) (dec_true Shared02.fact1516) (dec_false fact717) (dec_false fact718) (dec_true Shared02.fact1503) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_true Shared02.fact1496) (dec_true Shared02.fact1489) (dec_true fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false Shared02.fact1499) (dec_true Shared02.fact1506) (dec_false Shared02.fact1508) (dec_false fact731)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow239 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, Shared02.fact1514, realises239⟩
-- 00000000000000010000100: sum(half-disc, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness263 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises263 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  Core.mk_realises 1081344 (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_true fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_true fact753) (dec_false fact754) (dec_false fact755)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow263 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact756, realises263⟩
-- 10000000000000010000100: sum(half-disc, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness264 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises264 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  Core.mk_realises 1081345 (dec_true fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_true fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_true fact777) (dec_false fact778) (dec_false fact779)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow264 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact780, realises264⟩
-- 00001000000000010000100: sum(half-disc, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness265 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises265 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  Core.mk_realises 1081360 (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_true fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_true fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_false fact802) (dec_false fact803)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow265 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact804, realises265⟩
-- 10001000000000010000100: sum(half-disc, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness266 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises266 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  Core.mk_realises 1081361 (dec_true fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_true fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_true fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_true fact825) (dec_false fact826) (dec_false fact827)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow266 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact828, realises266⟩
-- 11001000000000010000100: sum(half-disc, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness267 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises267 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  Core.mk_realises 1081363 (dec_true fact829) (dec_true fact830) (dec_false fact831) (dec_false fact832) (dec_true fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_true fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_true fact849) (dec_false fact850) (dec_false fact851)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow267 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)), inferInstance, fact852, realises267⟩
-- 00000000000010010000100: open-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness272 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact853, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises272 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  Core.mk_realises 1085440 (dec_false fact853) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_true fact866) (dec_false fact867) (dec_false fact868) (dec_true fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_true fact874) (dec_false fact875) (dec_false fact876)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow272 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact877, realises272⟩
-- 00001000000010010000100: open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness274 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact878, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises274 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  Core.mk_realises 1085456 (dec_false fact878) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_true fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_true fact891) (dec_false fact892) (dec_false fact893) (dec_true fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_true fact899) (dec_false fact900) (dec_false fact901)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow274 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact902, realises274⟩
-- 10001000000010010000100: open-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness275 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact903, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises275 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  Core.mk_realises 1085457 (dec_true fact903) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_true fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_true fact916) (dec_false fact917) (dec_false fact918) (dec_true fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_true fact924) (dec_false fact925) (dec_false fact926)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow275 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact927, realises275⟩
-- 00001000000111010000100: sum(helly-space, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness289 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises289 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  Core.mk_realises 1095696 (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_true fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_true fact939) (dec_true fact940) (dec_true fact941) (dec_false fact942) (dec_true fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_true fact949) (dec_false fact950) (dec_false fact951)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow289 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact952, realises289⟩
-- 11001000000111010000100: sum(helly-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness291 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises291 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  Core.mk_realises 1095699 (dec_true fact953) (dec_true fact954) (dec_false fact955) (dec_false fact956) (dec_true fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_true fact964) (dec_true fact965) (dec_true fact966) (dec_false fact967) (dec_true fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_true fact973) (dec_false fact974) (dec_false fact975)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow291 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, fact976, realises291⟩
-- 10001110000101000000001: product(gillman-jerison-lambda, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness532 : (TopologyByExample.TDSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact980, fact983, fact984, fact985, fact987, fact990, fact992, fact995, fact997, fact1000, fact1001, fact1004, fact1008, fact1009, fact1015, fact1016, fact1018, fact1019, fact1022, fact1025, fact1026, fact1027, fact1031⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises532 : Core.studyRow ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  Core.mk_realises 4204657 (dec_true fact980) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_true fact987) (dec_true fact990) (dec_true fact992) (dec_false fact995) (dec_false fact997) (dec_false fact1000) (dec_false fact1001) (dec_true fact1004) (dec_false fact1008) (dec_true fact1009) (dec_false fact1015) (dec_false fact1016) (dec_false fact1018) (dec_false fact1019) (dec_false fact1022) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_true fact1031)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow532 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1033, realises532⟩
-- 10001110000101010000001: closed-extension(gillman-jerison-lambda)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness615 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) := ⟨fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises615 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)) = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  Core.mk_realises 4237425 (dec_true fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_true fact1038) (dec_true fact1039) (dec_true fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_true fact1045) (dec_false fact1046) (dec_true fact1047) (dec_false fact1048) (dec_true fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_true fact1057)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow615 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)), inferInstance, fact1058, realises615⟩
-- 11111110000101010000001: gillman-jerison-lambda
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness616 : (TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda) ∧ (T1Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda) ∧ (T2Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(CompactSpace TopologyByExample.GillmanJerisonLambda)) ∧ (LocallyCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Finite TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Countable TopologyByExample.GillmanJerisonLambda)) ∧ (¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (BaireSpace TopologyByExample.GillmanJerisonLambda) := ⟨fact979, fact978, fact988, fact977, fact986, fact989, fact991, fact994, fact996, fact999, fact998, fact1003, fact1007, fact1002, fact1014, fact1049, fact1017, fact1013, fact1021, fact1024, fact993, fact1020, fact1030⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises616 : Core.studyRow (TopologyByExample.GillmanJerisonLambda) = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  Core.mk_realises 4237439 (dec_true fact979) (dec_true fact978) (dec_true fact988) (dec_true fact977) (dec_true fact986) (dec_true fact989) (dec_true fact991) (dec_false fact994) (dec_false fact996) (dec_false fact999) (dec_false fact998) (dec_true fact1003) (dec_false fact1007) (dec_true fact1002) (dec_false fact1014) (dec_true fact1049) (dec_false fact1017) (dec_false fact1013) (dec_false fact1021) (dec_false fact1024) (dec_false fact993) (dec_false fact1020) (dec_true fact1030)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow616 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.GillmanJerisonLambda), inferInstance, fact1032, realises616⟩
-- 00001100000000000001001: closed-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness677 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises677 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  Core.mk_realises 4718640 (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_true fact1063) (dec_true fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_true fact1078) (dec_false fact1079) (dec_false fact1080) (dec_true fact1081)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow677 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1082, realises677⟩
-- 10001100000000000001001: closed-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness678 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises678 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  Core.mk_realises 4718641 (dec_true fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087) (dec_true fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_true fact1102) (dec_false fact1103) (dec_false fact1104) (dec_true fact1105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow678 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1106, realises678⟩
-- 00001100000010000001001: closed-extension(open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness688 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1107, fact1108, fact1110, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1109, fact1126, fact1133, fact1134, fact1135, fact1131, fact1136, fact1137⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises688 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  Core.mk_realises 4722736 (dec_false fact1107) (dec_false fact1108) (dec_false fact1110) (dec_false fact1114) (dec_true fact1115) (dec_true fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_true fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1109) (dec_false fact1126) (dec_false fact1133) (dec_false fact1134) (dec_true fact1135) (dec_false fact1131) (dec_false fact1136) (dec_true fact1137)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow688 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1138, realises688⟩
-- 10001100000010000001001: closed-extension(open-extension(sum(poset-two-zeros, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness689 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1139, fact1148, fact1150, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1149, fact1166, fact1169, fact1170, fact1140, fact1146, fact1171, fact1172⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises689 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  Core.mk_realises 4722737 (dec_true fact1139) (dec_false fact1148) (dec_false fact1150) (dec_false fact1154) (dec_true fact1155) (dec_true fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_true fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1149) (dec_false fact1166) (dec_false fact1169) (dec_false fact1170) (dec_true fact1140) (dec_false fact1146) (dec_false fact1171) (dec_true fact1172)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow689 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1173, realises689⟩
-- 00000000000000000000101: closed-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness741 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises741 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  Core.mk_realises 5242880 (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_true fact1194) (dec_false fact1195) (dec_true fact1196)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow741 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1197, realises741⟩
-- 10000000000000000000101: sum(half-disc, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness742 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1221⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises742 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  Core.mk_realises 5242881 (dec_true fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_true fact1218) (dec_false fact1219) (dec_true fact1221)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow742 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1222, realises742⟩
-- 00001000000000000000101: closed-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness743 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises743 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  Core.mk_realises 5242896 (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_true fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_true fact1243) (dec_false fact1244) (dec_true fact1245)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow743 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1246, realises743⟩
-- 10001000000000000000101: closed-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness744 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises744 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  Core.mk_realises 5242897 (dec_true fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_true fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_true fact1267) (dec_false fact1268) (dec_true fact1269)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow744 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1270, realises744⟩
-- 00001110000000000000101: sum(half-disc, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness745 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1271, fact1272, fact1273, fact1274, fact1275, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises745 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  Core.mk_realises 5242992 (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_true fact1275) (dec_true fact1277) (dec_true fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_true fact1292) (dec_false fact1293) (dec_true fact1294)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow745 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1295, realises745⟩
-- 10001110000000000000101: product(half-disc, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness746 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises746 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  Core.mk_realises 5242993 (dec_true fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_true fact1300) (dec_true fact1301) (dec_true fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_true fact1316) (dec_false fact1317) (dec_true fact1318)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow746 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1319, realises746⟩
-- 11001110000000000000101: product(half-disc, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness747 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1320, fact1321, fact1322, fact1323, fact475, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact485, fact487, fact489, fact491, fact493, fact495, fact1330, fact1331, fact499, fact501, fact503, fact1332⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises747 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  Core.mk_realises 5242995 (dec_true fact1320) (dec_true fact1321) (dec_false fact1322) (dec_false fact1323) (dec_true fact475) (dec_true fact1324) (dec_true fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact485) (dec_false fact487) (dec_false fact489) (dec_false fact491) (dec_false fact493) (dec_false fact495) (dec_false fact1330) (dec_false fact1331) (dec_false fact499) (dec_true fact501) (dec_false fact503) (dec_true fact1332)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow747 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact506, realises747⟩
-- 00000000000010000000101: closed-extension(open-extension(sum(half-disc, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness749 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1333, fact1335, fact1337, fact1341, fact1334, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1336, fact1352, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises749 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  Core.mk_realises 5246976 (dec_false fact1333) (dec_false fact1335) (dec_false fact1337) (dec_false fact1341) (dec_false fact1334) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_true fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1336) (dec_false fact1352) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_true fact1365) (dec_false fact1366) (dec_true fact1367)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow749 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1368, realises749⟩
-- 10000000000010000000101: open-extension(sum(half-disc, product(closed-ray-omega-one, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness750 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1369, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises750 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  Core.mk_realises 5246977 (dec_true fact1369) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_true fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_true fact1390) (dec_false fact1391) (dec_true fact1392)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow750 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1393, realises750⟩
-- 00001000000010000000101: closed-extension(open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness751 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1394, fact1395, fact1397, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1396, fact1413, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises751 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  Core.mk_realises 5246992 (dec_false fact1394) (dec_false fact1395) (dec_false fact1397) (dec_false fact1401) (dec_true fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_true fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1396) (dec_false fact1413) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_true fact1427) (dec_false fact1428) (dec_true fact1429)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow751 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1430, realises751⟩
-- 10001000000010000000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness752 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1431, fact1449, fact1451, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1450, fact1466, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises752 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  Core.mk_realises 5246993 (dec_true fact1431) (dec_false fact1449) (dec_false fact1451) (dec_false fact1454) (dec_true fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_true fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1450) (dec_false fact1466) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_true fact1478) (dec_false fact1479) (dec_true fact1480)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow752 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1481, realises752⟩
-- 00001110000010000000101: open-extension(sum(half-disc, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness753 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1482, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises753 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  Core.mk_realises 5247088 (dec_false fact1482) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_true fact1487) (dec_true fact1488) (dec_true fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_true fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_true fact1503) (dec_false fact1504) (dec_true fact1505)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow753 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1506, realises753⟩
-- 10001110000010000000101: open-extension(product(half-disc, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness754 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises754 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  Core.mk_realises 5247089 (dec_true fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_true fact1511) (dec_true fact1512) (dec_true fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_true fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_true fact1527) (dec_false fact1528) (dec_true fact1529)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow754 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1530, realises754⟩
-- 00001000000111000000101: closed-extension(sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness770 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1531, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises770 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  Core.mk_realises 5257232 (dec_false fact1531) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_true fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_true fact1553) (dec_false fact1554) (dec_true fact1555)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow770 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1556, realises770⟩
-- 10001000000111000000101: closed-extension(sum(helly-space, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness771 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1557, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises771 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  Core.mk_realises 5257233 (dec_true fact1557) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_true fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_true fact1569) (dec_true fact1570) (dec_true fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_true fact1578) (dec_false fact1579) (dec_true fact1580)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow771 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1581, realises771⟩
-- 10001110000111000000101: product(helly-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness773 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1582, fact1583, fact1584, fact1585, fact1586, fact1588, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1608⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises773 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  Core.mk_realises 5257329 (dec_true fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_true fact1586) (dec_true fact1588) (dec_true fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_true fact1595) (dec_true fact1596) (dec_true fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_true fact1604) (dec_false fact1605) (dec_true fact1608)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow773 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1609, realises773⟩
-- 11001110000111000000101: product(helly-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness774 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1610, fact1611, fact1612, fact1613, fact661, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact669, fact671, fact673, fact676, fact678, fact680, fact1620, fact1621, fact684, fact686, fact688, fact1622⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises774 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  Core.mk_realises 5257331 (dec_true fact1610) (dec_true fact1611) (dec_false fact1612) (dec_false fact1613) (dec_true fact661) (dec_true fact1614) (dec_true fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_true fact669) (dec_true fact671) (dec_true fact673) (dec_false fact676) (dec_false fact678) (dec_false fact680) (dec_false fact1620) (dec_false fact1621) (dec_false fact684) (dec_true fact686) (dec_false fact688) (dec_true fact1622)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow774 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact691, realises774⟩
-- 00000000000000010000101: closed-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness810 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises810 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  Core.mk_realises 5275648 (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_true fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_true fact1643) (dec_false fact1644) (dec_true fact1645)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow810 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1646, realises810⟩
-- 10000000000000010000101: sum(half-disc, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness811 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises811 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  Core.mk_realises 5275649 (dec_true fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_true fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_true fact1667) (dec_false fact1668) (dec_true fact1669)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow811 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1670, realises811⟩
-- 00001000000000010000101: closed-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness812 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises812 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  Core.mk_realises 5275664 (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_true fact1675) (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_true fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_true fact1691) (dec_false fact1692) (dec_true fact1693)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow812 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1694, realises812⟩
-- 10001000000000010000101: closed-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness813 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises813 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  Core.mk_realises 5275665 (dec_true fact1695) (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_true fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_false fact1709) (dec_true fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_true fact1715) (dec_false fact1716) (dec_true fact1717)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow813 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1718, realises813⟩
-- 00001110000000010000101: sum(half-disc, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness814 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises814 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  Core.mk_realises 5275760 (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_true fact1723) (dec_true fact1724) (dec_true fact1725) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_true fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_false fact1738) (dec_true fact1739) (dec_false fact1740) (dec_true fact1741)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow814 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1742, realises814⟩
-- 10001110000000010000101: closed-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness815 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) := ⟨fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises815 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  Core.mk_realises 5275761 (dec_true fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_true fact1747) (dec_true fact1748) (dec_true fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_true fact1758) (dec_false fact1759) (dec_false fact1760) (dec_false fact1761) (dec_false fact1762) (dec_true fact1763) (dec_false fact1764) (dec_true fact1765)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow815 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)), inferInstance, fact1766, realises815⟩
-- 11111110000000010000101: half-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness816 : (TopologyByExample.TDSpace TopologyByExample.HalfDisc) ∧ (T1Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.KCSpace TopologyByExample.HalfDisc) ∧ (T2Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.DSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.SoberSpace TopologyByExample.HalfDisc) ∧ (¬(AlexandrovDiscrete TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(CompactSpace TopologyByExample.HalfDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(PrespectralSpace TopologyByExample.HalfDisc)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HalfDisc) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HalfDisc)) ∧ (¬(Finite TopologyByExample.HalfDisc)) ∧ (¬(Countable TopologyByExample.HalfDisc)) ∧ (FirstCountableTopology TopologyByExample.HalfDisc) ∧ (¬(SecondCountableTopology TopologyByExample.HalfDisc)) ∧ (BaireSpace TopologyByExample.HalfDisc) := ⟨fact403, fact402, fact406, fact401, fact474, fact1276, fact418, fact396, fact404, fact412, fact416, fact419, fact422, fact415, fact411, fact747, fact427, fact410, fact430, fact434, fact436, fact441, fact1220⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises816 : Core.studyRow (TopologyByExample.HalfDisc) = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  Core.mk_realises 5275775 (dec_true fact403) (dec_true fact402) (dec_true fact406) (dec_true fact401) (dec_true fact474) (dec_true fact1276) (dec_true fact418) (dec_false fact396) (dec_false fact404) (dec_false fact412) (dec_false fact416) (dec_false fact419) (dec_false fact422) (dec_false fact415) (dec_false fact411) (dec_true fact747) (dec_false fact427) (dec_false fact410) (dec_false fact430) (dec_false fact434) (dec_true fact436) (dec_false fact441) (dec_true fact1220)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow816 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HalfDisc), inferInstance, fact444, realises816⟩
-- 00000000000010010000101: closed-extension(open-extension(sum(half-disc, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness818 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1767, fact1769, fact1771, fact1775, fact1768, fact1770, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises818 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  Core.mk_realises 5279744 (dec_false fact1767) (dec_false fact1769) (dec_false fact1771) (dec_false fact1775) (dec_false fact1768) (dec_false fact1770) (dec_false fact1776) (dec_false fact1777) (dec_false fact1778) (dec_false fact1779) (dec_false fact1780) (dec_false fact1781) (dec_true fact1782) (dec_false fact1783) (dec_false fact1784) (dec_true fact1785) (dec_false fact1786) (dec_false fact1795) (dec_false fact1796) (dec_false fact1797) (dec_true fact1798) (dec_false fact1799) (dec_true fact1800)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow818 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1801, realises818⟩
-- 10000000000010010000101: open-extension(sum(half-disc, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness819 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1802, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises819 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  Core.mk_realises 5279745 (dec_true fact1802) (dec_false fact1804) (dec_false fact1805) (dec_false fact1806) (dec_false fact1807) (dec_false fact1808) (dec_false fact1809) (dec_false fact1810) (dec_false fact1811) (dec_false fact1812) (dec_false fact1813) (dec_false fact1814) (dec_true fact1815) (dec_false fact1816) (dec_false fact1817) (dec_true fact1818) (dec_false fact1819) (dec_false fact1820) (dec_false fact1821) (dec_false fact1822) (dec_true fact1823) (dec_false fact1824) (dec_true fact1825)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow819 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1826, realises819⟩
-- 00001000000010010000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness820 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1827, fact1828, fact1830, fact1834, fact1835, fact1829, fact1836, fact1837, fact1838, fact1839, fact1840, fact1841, fact1842, fact1843, fact1844, fact1845, fact1846, fact1855, fact1856, fact1857, fact1858, fact1859, fact1860⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises820 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  Core.mk_realises 5279760 (dec_false fact1827) (dec_false fact1828) (dec_false fact1830) (dec_false fact1834) (dec_true fact1835) (dec_false fact1829) (dec_false fact1836) (dec_false fact1837) (dec_false fact1838) (dec_false fact1839) (dec_false fact1840) (dec_false fact1841) (dec_true fact1842) (dec_false fact1843) (dec_false fact1844) (dec_true fact1845) (dec_false fact1846) (dec_false fact1855) (dec_false fact1856) (dec_false fact1857) (dec_true fact1858) (dec_false fact1859) (dec_true fact1860)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow820 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1861, realises820⟩
-- 10001000000010010000101: closed-extension(open-extension(sum(half-disc, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness821 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1862, fact1874, fact1876, fact1879, fact1880, fact1875, fact1881, fact1882, fact1883, fact1884, fact1885, fact1886, fact1887, fact1888, fact1889, fact1890, fact1891, fact1900, fact1901, fact1902, fact1903, fact1904, fact1905⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises821 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  Core.mk_realises 5279761 (dec_true fact1862) (dec_false fact1874) (dec_false fact1876) (dec_false fact1879) (dec_true fact1880) (dec_false fact1875) (dec_false fact1881) (dec_false fact1882) (dec_false fact1883) (dec_false fact1884) (dec_false fact1885) (dec_false fact1886) (dec_true fact1887) (dec_false fact1888) (dec_false fact1889) (dec_true fact1890) (dec_false fact1891) (dec_false fact1900) (dec_false fact1901) (dec_false fact1902) (dec_true fact1903) (dec_false fact1904) (dec_true fact1905)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow821 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1906, realises821⟩
-- 00001110000010010000101: open-extension(sum(half-disc, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness822 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1907, fact1909, fact1910, fact1911, fact1912, fact1913, fact1914, fact1915, fact1916, fact1917, fact1918, fact1919, fact1920, fact1921, fact1922, fact1923, fact1924, fact1925, fact1926, fact1927, fact1928, fact1929, fact1930⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises822 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  Core.mk_realises 5279856 (dec_false fact1907) (dec_false fact1909) (dec_false fact1910) (dec_false fact1911) (dec_true fact1912) (dec_true fact1913) (dec_true fact1914) (dec_false fact1915) (dec_false fact1916) (dec_false fact1917) (dec_false fact1918) (dec_false fact1919) (dec_true fact1920) (dec_false fact1921) (dec_false fact1922) (dec_true fact1923) (dec_false fact1924) (dec_false fact1925) (dec_false fact1926) (dec_false fact1927) (dec_true fact1928) (dec_false fact1929) (dec_true fact1930)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow822 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1931, realises822⟩
-- 10001110000010010000101: open-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness823 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) := ⟨fact1932, fact1933, fact1934, fact1935, fact1936, fact1937, fact1938, fact1939, fact1940, fact1941, fact1942, fact1943, fact1944, fact1945, fact1946, fact1947, fact1948, fact1949, fact1950, fact1951, fact1952, fact1953, fact1954⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises823 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  Core.mk_realises 5279857 (dec_true fact1932) (dec_false fact1933) (dec_false fact1934) (dec_false fact1935) (dec_true fact1936) (dec_true fact1937) (dec_true fact1938) (dec_false fact1939) (dec_false fact1940) (dec_false fact1941) (dec_false fact1942) (dec_false fact1943) (dec_true fact1944) (dec_false fact1945) (dec_false fact1946) (dec_true fact1947) (dec_false fact1948) (dec_false fact1949) (dec_false fact1950) (dec_false fact1951) (dec_true fact1952) (dec_false fact1953) (dec_true fact1954)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow823 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)), inferInstance, fact1955, realises823⟩
-- 00001000000111010000101: closed-extension(sum(helly-space, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness839 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1956, fact1958, fact1959, fact1960, fact1961, fact1962, fact1963, fact1964, fact1965, fact1966, fact1967, fact1968, fact1969, fact1970, fact1971, fact1972, fact1973, fact1974, fact1975, fact1976, fact1977, fact1978, fact1979⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises839 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  Core.mk_realises 5290000 (dec_false fact1956) (dec_false fact1958) (dec_false fact1959) (dec_false fact1960) (dec_true fact1961) (dec_false fact1962) (dec_false fact1963) (dec_false fact1964) (dec_false fact1965) (dec_false fact1966) (dec_false fact1967) (dec_true fact1968) (dec_true fact1969) (dec_true fact1970) (dec_false fact1971) (dec_true fact1972) (dec_false fact1973) (dec_false fact1974) (dec_false fact1975) (dec_false fact1976) (dec_true fact1977) (dec_false fact1978) (dec_true fact1979)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow839 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1980, realises839⟩
-- 10001000000111010000101: closed-extension(sum(helly-space, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness840 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1981, fact1983, fact1984, fact1985, fact1986, fact1987, fact1988, fact1989, fact1990, fact1991, fact1992, fact1993, fact1994, fact1995, fact1996, fact1997, fact1998, fact1999, fact2000, fact2001, fact2002, fact2003, fact2004⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises840 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  Core.mk_realises 5290001 (dec_true fact1981) (dec_false fact1983) (dec_false fact1984) (dec_false fact1985) (dec_true fact1986) (dec_false fact1987) (dec_false fact1988) (dec_false fact1989) (dec_false fact1990) (dec_false fact1991) (dec_false fact1992) (dec_true fact1993) (dec_true fact1994) (dec_true fact1995) (dec_false fact1996) (dec_true fact1997) (dec_false fact1998) (dec_false fact1999) (dec_false fact2000) (dec_false fact2001) (dec_true fact2002) (dec_false fact2003) (dec_true fact2004)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow840 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))), inferInstance, fact2005, realises840⟩
-- 00001110000111010000101: sum(helly-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness841 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact2006, fact2007, fact2008, fact2009, fact2010, fact2011, fact2012, fact2013, fact2014, fact2015, fact2016, fact2017, fact2018, fact2019, fact2020, fact2021, fact2022, fact2023, fact2024, fact2025, fact2026, fact2027, fact2028⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises841 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  Core.mk_realises 5290096 (dec_false fact2006) (dec_false fact2007) (dec_false fact2008) (dec_false fact2009) (dec_true fact2010) (dec_true fact2011) (dec_true fact2012) (dec_false fact2013) (dec_false fact2014) (dec_false fact2015) (dec_false fact2016) (dec_true fact2017) (dec_true fact2018) (dec_true fact2019) (dec_false fact2020) (dec_true fact2021) (dec_false fact2022) (dec_false fact2023) (dec_false fact2024) (dec_false fact2025) (dec_true fact2026) (dec_false fact2027) (dec_true fact2028)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow841 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact2029, realises841⟩
-- 11111110000111010000101: helly-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness843 : (TopologyByExample.TDSpace TopologyByExample.Helly.Space) ∧ (T1Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.Helly.Space) ∧ (T2Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.DSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.Helly.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space) ∧ (CompactSpace TopologyByExample.Helly.Space) ∧ (LocallyCompactSpace TopologyByExample.Helly.Space) ∧ (¬(PrespectralSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Helly.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Helly.Space)) ∧ (¬(Finite TopologyByExample.Helly.Space)) ∧ (¬(Countable TopologyByExample.Helly.Space)) ∧ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (¬(SecondCountableTopology TopologyByExample.Helly.Space)) ∧ (BaireSpace TopologyByExample.Helly.Space) := ⟨Shared02.fact1509, Shared02.fact1500, Shared01.fact747, Shared02.fact1490, Shared02.fact1501, fact1587, fact1589, Shared01.fact742, Shared01.fact765, Shared01.fact745, Shared01.fact744, Shared02.fact1494, Shared02.fact1487, Shared02.fact1493, Shared01.fact754, fact943, Shared01.fact764, Shared01.fact753, Shared01.fact761, Shared02.fact1498, Shared02.fact1504, Shared02.fact1507, fact1607⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises843 : Core.studyRow (TopologyByExample.Helly.Space) = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  Core.mk_realises 5290111 (dec_true Shared02.fact1509) (dec_true Shared02.fact1500) (dec_true Shared01.fact747) (dec_true Shared02.fact1490) (dec_true Shared02.fact1501) (dec_true fact1587) (dec_true fact1589) (dec_false Shared01.fact742) (dec_false Shared01.fact765) (dec_false Shared01.fact745) (dec_false Shared01.fact744) (dec_true Shared02.fact1494) (dec_true Shared02.fact1487) (dec_true Shared02.fact1493) (dec_false Shared01.fact754) (dec_true fact943) (dec_false Shared01.fact764) (dec_false Shared01.fact753) (dec_false Shared01.fact761) (dec_false Shared02.fact1498) (dec_true Shared02.fact1504) (dec_false Shared02.fact1507) (dec_true fact1607)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow843 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Helly.Space), inferInstance, Shared02.fact1512, realises843⟩
-- 00000000000100010000111: closed-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness958 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) := ⟨fact2030, fact2032, fact2033, fact2034, fact2035, fact2036, fact2037, fact2038, fact2039, fact2040, fact2041, fact2042, fact2043, fact2044, fact2045, fact2046, fact2047, fact2048, fact2049, fact2050, fact2051, fact2052, fact2053⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises958 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  Core.mk_realises 7374848 (dec_false fact2030) (dec_false fact2032) (dec_false fact2033) (dec_false fact2034) (dec_false fact2035) (dec_false fact2036) (dec_false fact2037) (dec_false fact2038) (dec_false fact2039) (dec_false fact2040) (dec_false fact2041) (dec_true fact2042) (dec_false fact2043) (dec_false fact2044) (dec_false fact2045) (dec_true fact2046) (dec_false fact2047) (dec_false fact2048) (dec_false fact2049) (dec_false fact2050) (dec_true fact2051) (dec_true fact2052) (dec_true fact2053)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow958 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact2054, realises958⟩
-- 00000000000110010000111: closed-extension(open-extension(hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness965 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact2055, fact2057, fact2059, fact2063, fact2056, fact2058, fact2064, fact2065, fact2066, fact2067, fact2068, fact2069, fact2070, fact2071, fact2072, fact2073, fact2074, fact2077, fact2078, fact2079, fact2080, fact2081, fact2082⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises965 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  Core.mk_realises 7378944 (dec_false fact2055) (dec_false fact2057) (dec_false fact2059) (dec_false fact2063) (dec_false fact2056) (dec_false fact2058) (dec_false fact2064) (dec_false fact2065) (dec_false fact2066) (dec_false fact2067) (dec_false fact2068) (dec_true fact2069) (dec_true fact2070) (dec_false fact2071) (dec_false fact2072) (dec_true fact2073) (dec_false fact2074) (dec_false fact2077) (dec_false fact2078) (dec_false fact2079) (dec_true fact2080) (dec_true fact2081) (dec_true fact2082)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow965 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact2083, realises965⟩
-- 00000000000101000001110: product(product(right-order-rational-unit-interval, two-limit-sequence), gao-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1123 : (¬(TopologyByExample.TDSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T1Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T2Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(CompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (LocallyCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(PrespectralSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CoherentSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(Finite (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (Countable (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (FirstCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (SecondCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(BaireSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) := ⟨fact2089, fact2094, fact2100, fact2103, fact2105, fact2106, fact2109, fact2112, fact2114, fact2116, fact2118, fact2121, fact2125, fact2127, fact2129, fact2131, fact2133, fact2136, fact2138, fact2140, fact2144, fact2146, fact2147⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1123 : Core.studyRow (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  Core.mk_realises 3680256 (dec_false fact2089) (dec_false fact2094) (dec_false fact2100) (dec_false fact2103) (dec_false fact2105) (dec_false fact2106) (dec_false fact2109) (dec_false fact2112) (dec_false fact2114) (dec_false fact2116) (dec_false fact2118) (dec_true fact2121) (dec_false fact2125) (dec_true fact2127) (dec_false fact2129) (dec_false fact2131) (dec_false fact2133) (dec_false fact2136) (dec_false fact2138) (dec_true fact2140) (dec_true fact2144) (dec_true fact2146) (dec_false fact2147)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)), inferInstance, fact2150, realises1123⟩
-- 00000000000100000001110: sum(product(product(right-order-rational-unit-interval, two-limit-sequence), gao-space), coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1273 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T1Space ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (Countable ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (FirstCountableTopology ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(BaireSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact2151, fact2152, fact2153, fact2154, fact2155, fact2156, fact2157, fact2158, fact2159, fact2160, fact2161, fact2162, fact2163, fact2164, fact2165, fact2166, fact2167, fact2168, fact2169, fact2170, fact2171, fact2172, fact2173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1273 : Core.studyRow ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (3672064 : Nat).testBit i.val) :=
  Core.mk_realises 3672064 (dec_false fact2151) (dec_false fact2152) (dec_false fact2153) (dec_false fact2154) (dec_false fact2155) (dec_false fact2156) (dec_false fact2157) (dec_false fact2158) (dec_false fact2159) (dec_false fact2160) (dec_false fact2161) (dec_true fact2162) (dec_false fact2163) (dec_false fact2164) (dec_false fact2165) (dec_false fact2166) (dec_false fact2167) (dec_false fact2168) (dec_false fact2169) (dec_true fact2170) (dec_true fact2171) (dec_true fact2172) (dec_false fact2173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1273 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3672064 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact2174, realises1273⟩
-- 11001100000000000001001: alexandroff-duplicate(sum(two-limit-sequence, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1355 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact2176, fact2175, fact2177, fact2178, fact2179, fact2180, fact2181, fact2183, fact2187, fact2189, fact2191, fact2192, fact2193, fact2190, fact2188, fact2194, fact2195, fact2198, fact2199, fact2184, fact2182, fact2200, fact2201⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1355 : Core.studyRow (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4718643 : Nat).testBit i.val) :=
  Core.mk_realises 4718643 (dec_true fact2176) (dec_true fact2175) (dec_false fact2177) (dec_false fact2178) (dec_true fact2179) (dec_true fact2180) (dec_false fact2181) (dec_false fact2183) (dec_false fact2187) (dec_false fact2189) (dec_false fact2191) (dec_false fact2192) (dec_false fact2193) (dec_false fact2190) (dec_false fact2188) (dec_false fact2194) (dec_false fact2195) (dec_false fact2198) (dec_false fact2199) (dec_true fact2184) (dec_false fact2182) (dec_false fact2200) (dec_true fact2201)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718643 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact2202, realises1355⟩
-- 00001000100101000000000: he-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1422 : (¬(TopologyByExample.TDSpace TopologyByExample.HeDcpo)) ∧ (¬(T1Space TopologyByExample.HeDcpo)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.HeDcpo)) ∧ (¬(T2Space TopologyByExample.HeDcpo)) ∧ (TopologyByExample.DSpace TopologyByExample.HeDcpo) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.HeDcpo)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.HeDcpo)) ∧ (¬(AlexandrovDiscrete TopologyByExample.HeDcpo)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.HeDcpo) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HeDcpo)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HeDcpo)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.HeDcpo) ∧ (¬(CompactSpace TopologyByExample.HeDcpo)) ∧ (LocallyCompactSpace TopologyByExample.HeDcpo) ∧ (¬(PrespectralSpace TopologyByExample.HeDcpo)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.HeDcpo)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HeDcpo)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HeDcpo)) ∧ (¬(Finite TopologyByExample.HeDcpo)) ∧ (¬(Countable TopologyByExample.HeDcpo)) ∧ (¬(FirstCountableTopology TopologyByExample.HeDcpo)) ∧ (¬(SecondCountableTopology TopologyByExample.HeDcpo)) ∧ (¬(BaireSpace TopologyByExample.HeDcpo)) := ⟨fact2206, fact2207, fact2209, fact2211, fact2212, fact2215, fact2210, fact2205, fact2203, fact2217, fact2216, fact2218, fact2219, fact2213, fact2220, fact2208, fact2221, fact2224, fact2225, fact2227, fact2204, fact2226, fact2214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1422 : Core.studyRow (TopologyByExample.HeDcpo) = (fun i ↦ (10512 : Nat).testBit i.val) :=
  Core.mk_realises 10512 (dec_false fact2206) (dec_false fact2207) (dec_false fact2209) (dec_false fact2211) (dec_true fact2212) (dec_false fact2215) (dec_false fact2210) (dec_false fact2205) (dec_true fact2203) (dec_false fact2217) (dec_false fact2216) (dec_true fact2218) (dec_false fact2219) (dec_true fact2213) (dec_false fact2220) (dec_false fact2208) (dec_false fact2221) (dec_false fact2224) (dec_false fact2225) (dec_false fact2227) (dec_false fact2204) (dec_false fact2226) (dec_false fact2214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1422 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10512 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HeDcpo), inferInstance, fact2228, realises1422⟩
-- 00001000100111000000000: open-extension(he-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1423 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) := ⟨fact2229, fact2231, fact2232, fact2233, fact2234, fact2235, fact2236, fact2237, fact2238, fact2239, fact2240, fact2241, fact2242, fact2243, fact2244, fact2245, fact2246, fact2247, fact2248, fact2249, fact2250, fact2251, fact2252⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1423 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)) = (fun i ↦ (14608 : Nat).testBit i.val) :=
  Core.mk_realises 14608 (dec_false fact2229) (dec_false fact2231) (dec_false fact2232) (dec_false fact2233) (dec_true fact2234) (dec_false fact2235) (dec_false fact2236) (dec_false fact2237) (dec_true fact2238) (dec_false fact2239) (dec_false fact2240) (dec_true fact2241) (dec_true fact2242) (dec_true fact2243) (dec_false fact2244) (dec_false fact2245) (dec_false fact2246) (dec_false fact2247) (dec_false fact2248) (dec_false fact2249) (dec_false fact2250) (dec_false fact2251) (dec_false fact2252)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1423 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)), inferInstance, fact2253, realises1423⟩
-- 00001000100101000000001: closed-extension(he-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1424 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))) := ⟨fact2254, fact2255, fact2256, fact2257, fact2258, fact2259, fact2260, fact2261, fact2262, fact2263, fact2264, fact2265, fact2266, fact2267, fact2268, fact2269, fact2270, fact2271, fact2272, fact2273, fact2274, fact2275, fact2276⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1424 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)) = (fun i ↦ (4204816 : Nat).testBit i.val) :=
  Core.mk_realises 4204816 (dec_false fact2254) (dec_false fact2255) (dec_false fact2256) (dec_false fact2257) (dec_true fact2258) (dec_false fact2259) (dec_false fact2260) (dec_false fact2261) (dec_true fact2262) (dec_false fact2263) (dec_false fact2264) (dec_true fact2265) (dec_false fact2266) (dec_true fact2267) (dec_false fact2268) (dec_false fact2269) (dec_false fact2270) (dec_false fact2271) (dec_false fact2272) (dec_false fact2273) (dec_false fact2274) (dec_false fact2275) (dec_true fact2276)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1424 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)), inferInstance, fact2277, realises1424⟩
-- 00001000100111000000001: open-extension(closed-extension(he-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1425 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) := ⟨fact2278, fact2279, fact2281, fact2286, fact2287, fact2288, fact2289, fact2290, fact2291, fact2292, fact2293, fact2294, fact2295, fact2296, fact2297, fact2280, fact2298, fact2301, fact2302, fact2303, fact2304, fact2305, fact2306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1425 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))) = (fun i ↦ (4208912 : Nat).testBit i.val) :=
  Core.mk_realises 4208912 (dec_false fact2278) (dec_false fact2279) (dec_false fact2281) (dec_false fact2286) (dec_true fact2287) (dec_false fact2288) (dec_false fact2289) (dec_false fact2290) (dec_true fact2291) (dec_false fact2292) (dec_false fact2293) (dec_true fact2294) (dec_true fact2295) (dec_true fact2296) (dec_false fact2297) (dec_false fact2280) (dec_false fact2298) (dec_false fact2301) (dec_false fact2302) (dec_false fact2303) (dec_false fact2304) (dec_false fact2305) (dec_true fact2306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1425 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))), inferInstance, fact2307, realises1425⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
